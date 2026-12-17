import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

import '../../../../core/camera/camera_service.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/obstacle_detection_result.dart';
import '../models/raw_detection_model.dart';

class TfliteObstacleDatasource {
  Interpreter? _interpreter;
  List<String> _labels = const [];
  int _simCounter = 0;

  static const Map<String, double> _referenceWidths = {
    'person': 0.5,
    'car': 1.8,
    'motorcycle': 0.8,
    'bicycle': 0.6,
    'bus': 2.5,
    'truck': 2.4,
    'chair': 0.5,
    'dining table': 1.2,
    'open_drain': 0.8,
    'market_stall': 2.0,
    'low_hanging_sign': 1.2,
  };

  Future<void> init() async {
    _labels = await _loadLabels();
    if (AppConstants.simulated) return;

    try {
      final options = InterpreterOptions()..threads = 2;
      _interpreter = await Interpreter.fromAsset(
        AppConstants.obstacleModelAsset,
        options: options,
      );
      debugPrint('Obstacle TFLite model loaded: ${AppConstants.obstacleModelAsset}');
    } catch (e) {
      debugPrint('Obstacle TFLite load failed; using simulation: $e');
      _interpreter = null;
    }
  }

  Future<List<DetectedObstacle>> detect(CameraFrame frame) async {
    if (_interpreter == null || AppConstants.simulated) {
      return _simulate(frame);
    }

    try {
      return _runRealInference(frame);
    } catch (e) {
      debugPrint('Obstacle inference failed; simulation fallback: $e');
      return _simulate(frame);
    }
  }

  Future<List<String>> _loadLabels() async {
    try {
      final data = await rootBundle.loadString(AppConstants.cocoLabelsAsset);
      return data
          .split('\n')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    } catch (_) {
      return ['person', 'car', 'motorcycle', 'open_drain', 'market_stall'];
    }
  }

  List<DetectedObstacle> _runRealInference(CameraFrame frame) {
    // 1. Decode camera frame bytes to an image.Image (RGB).
    //    Real frames arrive as YUV420 planes; simulated frames are random bytes.
    final decoded = _decodeFrame(frame);
    if (decoded == null) {
      return _simulate(frame);
    }

    // 2. Resize to model input size (320x320).
    final resized = img.copyResize(decoded,
        width: AppConstants.obstacleInputSize,
        height: AppConstants.obstacleInputSize);

    // 3. Build input tensor. INT8 quantized models expect uint8 [1, 320, 320, 3].
    final input = List.generate(
      1,
      (_) => List.generate(
        AppConstants.obstacleInputSize,
        (y) => List.generate(
          AppConstants.obstacleInputSize,
          (x) {
            final p = resized.getPixel(x, y);
            return [
              img.getRed(p),
              img.getGreen(p),
              img.getBlue(p),
            ];
          },
        ),
      ),
    );

    // 4. Run inference.
    final outputs = <dynamic>[];
    _interpreter!.run(input, outputs);

    // 5. Decode output. Try common SSD-style format first:
    //    outputs[0] = boxes [1, N, 4], outputs[1] = classes [1, N],
    //    outputs[2] = scores [1, N], outputs[3] = num_detections [1]
    final rawDetections = _decodeSsdOutput(outputs, _labels);
    if (rawDetections.isNotEmpty) {
      return _buildObstacles(rawDetections, frame.width);
    }

    // 6. Fallback: single-tensor output (e.g. YOLOv8) requires NMS which is
    //    model-specific. Return simulation and log that real format is unsupported.
    debugPrint('Obstacle TFLite output format not recognized; using simulation.');
    return _simulate(frame);
  }

  /// Decode YUV420 / RGB camera frame bytes into an [img.Image].
  img.Image? _decodeFrame(CameraFrame frame) {
    try {
      if (frame.format == 'yuv420') {
        return _yuv420ToImage(frame.bytes, frame.width, frame.height);
      }
      // Fallback: try decoding as a generic image (JPEG/PNG).
      return img.decodeImage(frame.bytes);
    } catch (e) {
      debugPrint('Frame decode failed: $e');
      return null;
    }
  }

  /// Convert YUV420 planar bytes (NV21/I420 style from camera plugin) to RGB image.
  img.Image? _yuv420ToImage(Uint8List bytes, int width, int height) {
    try {
      final yPlaneSize = width * height;
      final uvPlaneSize = (width ~/ 2) * (height ~/ 2);

      final y = Uint8List.view(bytes.buffer, 0, yPlaneSize);
      final u = Uint8List.view(bytes.buffer, yPlaneSize, uvPlaneSize);
      final v = Uint8List.view(bytes.buffer, yPlaneSize + uvPlaneSize, uvPlaneSize);

      final image = img.Image(width: width, height: height);

      for (var yp = 0; yp < height; yp++) {
        for (var xp = 0; xp < width; xp++) {
          final yIdx = yp * width + xp;
          final uvIdx = (yp ~/ 2) * (width ~/ 2) + (xp ~/ 2);

          final yVal = y[yIdx].toDouble();
          final uVal = u[uvIdx].toDouble() - 128.0;
          final vVal = v[uvIdx].toDouble() - 128.0;

          // YUV to RGB conversion (BT.601)
          var r = yVal + 1.402 * vVal;
          var g = yVal - 0.344 * uVal - 0.714 * vVal;
          var b = yVal + 1.772 * uVal;

          r = r.clamp(0, 255);
          g = g.clamp(0, 255);
          b = b.clamp(0, 255);

          image.setPixelRgba(xp, yp, r.toInt(), g.toInt(), b.toInt(), 255);
        }
      }
      return image;
    } catch (e) {
      debugPrint('YUV420 decode failed: $e');
      return null;
    }
  }

  /// Decode SSD-style TFLite output into raw detections.
  /// Expected outputs:
  ///   outputs[0]: boxes  [1, num_detections, 4]  (ymin, xmin, ymax, xmax)
  ///   outputs[1]: classes [1, num_detections]
  ///   outputs[2]: scores  [1, num_detections]
  ///   outputs[3]: num_detections [1]
  List<RawDetectionModel> _decodeSsdOutput(
      List<dynamic> outputs, List<String> labels) {
    if (outputs.length < 4) return [];

    try {
      final boxes = outputs[0] as List<dynamic>;
      final classes = outputs[1] as List<dynamic>;
      final scores = outputs[2] as List<dynamic>;
      final numDetections = outputs[3] as List<dynamic>;

      final count = (numDetections[0] as num).toInt();
      final detections = <RawDetectionModel>[];

      for (var i = 0; i < count && i < scores.length; i++) {
        final score = (scores[i] as num).toDouble();
        if (score < AppConstants.obstacleConfidenceThreshold) continue;

        final classIdx = (classes[i] as num).toInt();
        final label = classIdx < labels.length
            ? labels[classIdx]
            : 'unknown';

        // boxes[i] = [ymin, xmin, ymax, xmax] normalized 0-1
        final box = boxes[i] as List<dynamic>;
        final top = (box[0] as num).toDouble();
        final left = (box[1] as num).toDouble();
        final bottom = (box[2] as num).toDouble();
        final right = (box[3] as num).toDouble();

        detections.add(
          RawDetectionModel(
            label: label,
            confidence: score,
            top: top.clamp(0.0, 1.0),
            left: left.clamp(0.0, 1.0),
            bottom: bottom.clamp(0.0, 1.0),
            right: right.clamp(0.0, 1.0),
          ),
        );
      }
      return detections;
    } catch (e) {
      debugPrint('SSD output decode failed: $e');
      return [];
    }
  }

  List<DetectedObstacle> _buildObstacles(
      List<RawDetectionModel> raw, int frameWidth) {
    return raw
        .where((r) => r.confidence >= AppConstants.obstacleConfidenceThreshold)
        .map((r) {
      final distance = _estimateDistance(r.label, r.widthNorm, frameWidth);
      final zone = _classifyZone(distance);
      final direction = _classifyDirection(r.left, r.right);
      return DetectedObstacle(
        label: r.label.replaceAll('_', ' '),
        confidence: r.confidence,
        zone: zone,
        direction: direction,
        estimatedDistanceMeters: distance,
        trackingId: '${r.label}-${direction.name}',
      );
    }).toList();
  }

  List<DetectedObstacle> _simulate(CameraFrame frame) {
    _simCounter++;
    final cycle = _simCounter % 45;
    final simulatedRaw = <RawDetectionModel>[];

    if (cycle < 12) {
      simulatedRaw.add(
        const RawDetectionModel(
          label: 'person',
          confidence: 0.86,
          top: 0.10,
          left: 0.40,
          bottom: 0.92,
          right: 0.62,
        ),
      );
    } else if (cycle < 24) {
      simulatedRaw.add(
        const RawDetectionModel(
          label: 'motorcycle',
          confidence: 0.78,
          top: 0.20,
          left: 0.02,
          bottom: 0.90,
          right: 0.34,
        ),
      );
    } else if (cycle < 35) {
      simulatedRaw.add(
        const RawDetectionModel(
          label: 'open_drain',
          confidence: 0.74,
          top: 0.70,
          left: 0.48,
          bottom: 0.98,
          right: 0.90,
        ),
      );
    }

    return _buildObstacles(simulatedRaw, frame.width);
  }

  double _estimateDistance(String label, double boxWidthNorm, int frameWidth) {
    final refWidth = _referenceWidths[label] ?? 0.5;
    const focalLengthPixels = 600.0;
    final pixelWidth = max(1.0, boxWidthNorm * frameWidth);
    return (focalLengthPixels * refWidth) / pixelWidth;
  }

  ObstacleZone _classifyZone(double distanceM) {
    if (distanceM <= AppConstants.nearThresholdMeters) return ObstacleZone.near;
    if (distanceM <= AppConstants.warningThresholdMeters) {
      return ObstacleZone.warning;
    }
    return ObstacleZone.clear;
  }

  ObstacleDirection _classifyDirection(double left, double right) {
    final center = (left + right) / 2;
    if (center < 0.33) return ObstacleDirection.left;
    if (center > 0.67) return ObstacleDirection.right;
    return ObstacleDirection.center;
  }

  void dispose() => _interpreter?.close();
}
