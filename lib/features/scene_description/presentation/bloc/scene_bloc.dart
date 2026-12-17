import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/camera/camera_service.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/network/connectivity_service.dart';
import '../../../../core/tts/tts_service.dart';
import '../../domain/usecases/describe_scene_usecase.dart';
import '../../../obstacle_detection/domain/usecases/detect_obstacles_usecase.dart';

abstract class SceneEvent extends Equatable {
  const SceneEvent();
  @override
  List<Object?> get props => [];
}

class RequestSceneDescription extends SceneEvent {
  const RequestSceneDescription();
}

abstract class SceneState extends Equatable {
  const SceneState();
  @override
  List<Object?> get props => [];
}

class SceneIdle extends SceneState {
  const SceneIdle();
}

class SceneLoading extends SceneState {
  const SceneLoading();
}

class SceneLoaded extends SceneState {
  final String description;
  const SceneLoaded(this.description);
  @override
  List<Object?> get props => [description];
}

class SceneOfflineError extends SceneState {
  const SceneOfflineError();
}

class SceneError extends SceneState {
  final String message;
  const SceneError(this.message);
  @override
  List<Object?> get props => [message];
}

class SceneBloc extends Bloc<SceneEvent, SceneState> {
  final DescribeSceneUseCase _describeScene;
  final DetectObstaclesUseCase _detectObstacles;
  final ConnectivityService _connectivity;
  final TtsService _tts;
  final CameraService _camera;
  final AppDatabase _db;

  SceneBloc(
    this._describeScene,
    this._detectObstacles,
    this._connectivity,
    this._tts,
    this._camera,
    this._db,
  ) : super(const SceneIdle()) {
    on<RequestSceneDescription>(_onRequest);
  }

  Future<void> _onRequest(
    RequestSceneDescription event,
    Emitter<SceneState> emit,
  ) async {
    final connected = await _connectivity.isConnected;

    // Offline alternative: use on-device obstacle detection to give a basic
    // scene description when cloud scene description is unavailable.
    if (!connected && !AppConstants.simulated) {
      emit(const SceneLoading());
      await _tts.speak(
        'No internet. Describing what is nearby using on-device object detection.',
        priority: TtsPriority.high,
      );

      final image = await _camera.captureStill();
      if (image != null) {
        final frames = <CameraFrame>[];
        frames.add(CameraFrame(
          bytes: await image.readAsBytes(),
          width: 640,
          height: 480,
          timestamp: DateTime.now(),
          format: 'rgb',
        ));
        final result = await _detectObstacles(
          Stream.fromIterable(frames),
        ).first;

        await result.fold(
          (failure) async {
            emit(const SceneOfflineError());
            await _tts.speak(
              'Scene description is unavailable offline and object detection failed.',
              priority: TtsPriority.high,
            );
            await _db.insertUsageEvent(moduleId: ModuleIds.scene, outcome: 'offline_failed');
          },
          (obstacles) async {
            if (obstacles.isEmpty) {
              final desc = 'No obstacles detected nearby. The path seems clear.';
              emit(SceneLoaded(desc));
              await _tts.speak(desc, priority: TtsPriority.normal);
              await _db.insertUsageEvent(moduleId: ModuleIds.scene, outcome: 'offline_clear');
            } else {
              final zones = <String>{};
              for (final o in obstacles) {
                zones.add('${o.label} ${o.direction.name}');
              }
              final desc = 'Nearby objects: ${zones.join(', ')}.';
              emit(SceneLoaded(desc));
              await _tts.speak(desc, priority: TtsPriority.normal);
              await _db.insertUsageEvent(moduleId: ModuleIds.scene, outcome: 'offline_described');
            }
          },
        );
      } else {
        emit(const SceneOfflineError());
        await _tts.speak(
          'Scene description is unavailable offline.',
          priority: TtsPriority.high,
        );
        await _db.insertUsageEvent(moduleId: ModuleIds.scene, outcome: 'offline_no_camera');
      }
      return;
    }

    emit(const SceneLoading());
    await _tts.speak('Describing the scene, please wait.', priority: TtsPriority.high);

    final image = await _camera.captureStill();
    final result = await _describeScene(image);
    await result.fold(
      (failure) async {
        emit(SceneError(failure.message));
        await _tts.speak(
          'Scene description is unavailable right now. Please try again later.',
          priority: TtsPriority.high,
        );
        await _db.insertUsageEvent(moduleId: ModuleIds.scene, outcome: 'error');
      },
      (description) async {
        emit(SceneLoaded(description));
        await _tts.speak(description, priority: TtsPriority.normal);
        await _db.insertUsageEvent(moduleId: ModuleIds.scene, outcome: 'described');
      },
    );
  }
}
