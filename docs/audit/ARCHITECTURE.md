# Architecture â€” NetraX (based on the source repository)

**Source:** `C:\engazewell-system\dr-ai\the source repository`  
**Pattern:** Clean Architecture + BLoC (Business Logic Component)  
**Dependency injection:** GetIt (service locator) with manual registration in `injection_container.dart`

---

## 1. High-level architecture

The Flutter app is organized into three layers per feature:

```
presentation/   -> UI pages (Scaffold, BlocBuilder, Semantics)
domain/         -> Use cases, repository interfaces, entities
data/           -> Repository implementations, datasources (TFLite, ML Kit, HTTP)
```

Core services (camera, TTS, voice, settings, database, network, sync, model update) live under `lib/core/` and are injected via GetIt.

A floating camera overlay in `main.dart` renders a live preview above all pages when `debugCameraPreview` is enabled.

---

## 2. Layer responsibilities

### Presentation layer
- Stateless/Stateful Flutter widgets (pages, cards, buttons)
- `BlocProvider` + `BlocBuilder` to bind UI to BLoC states
- `Semantics` wrappers with labels, hints, liveRegion, button/toggled flags for TalkBack
- Routes registered in `main.dart`: `/home`, `/obstacle`, `/ocr`, `/scene`, `/currency`, `/faces`, `/settings`, `/enrolment`

### BLoC layer
- Event/state pattern using `flutter_bloc` and `equatable`
- Converts UI events into use-case calls; emits loading/success/error states
- Handles TTS announcements, haptics, database logging, suppression policies

### Domain layer
- Use cases (e.g. `DetectObstaclesUseCase`, `RecognizeTextUseCase`, `ClassifyCurrencyUseCase`, `DescribeSceneUseCase`)
- Repository interfaces (abstract classes)
- Entities (e.g. `DetectedObstacle`, `OcrResult`, `CurrencyResult`, `RawDetectionModel`)
- Services (e.g. `AlertSuppressionPolicy`)

### Data layer
- Repository implementations (e.g. `ObstacleRepositoryImpl`, `OcrRepositoryImpl`, `CurrencyRepositoryImpl`)
- Datasources:
  - `TfliteObstacleDatasource` â€” TFLite interpreter, simulation fallback
  - `MlKitOcrDatasource` â€” Google ML Kit text recognition (Latin)
  - `SceneRemoteDatasource` â€” HTTP POST to backend `/scene/describe`
  - `TfliteCurrencyDatasource` â€” TFLite classifier, simulation fallback
  - `FaceRecognitionDatasource` â€” BlazeFace + MobileFaceNet + optional cloud match
- Models: `raw_detection_model.dart`, `currency_result.dart`, `ocr_result.dart`, etc.

### Core services
- `CameraService` â€” CameraController lifecycle
- `TtsService` â€” flutter_tts with priority levels (critical/high/normal/low)
- `VoiceCommandService` + `VoiceCommandRouter` â€” speech_to_text keyword dispatch
- `SettingsService` â€” SharedPreferences (language, rate, contrast, camera preview)
- `ConnectivityService` â€” connectivity_plus stream
- `DioClient` â€” Dio HTTP client with base URL from `--dart-define=API_BASE_URL`
- `AppDatabase` â€” JSON file-based local queue (drift declared but unused)
- `SyncService` â€” offline queue, batch sync, retry with backoff
- `ModelUpdateService` â€” OTA TFLite download + SHA-256 verification

---

## 3. Data flow (offline-first)

```
User action (button / voice command)
        |
        v
BLoC event  ---------------------------+
        |                              |
        v                              |
UseCase calls Datasource               |
        |                              |
   [Offline path]                      |
   - TFLite / ML Kit / TTS local       |
   - Result cached in AppDatabase      |
   - SyncService queues for later      |
        |                              |
   [Online path (scene/face/OTA)]      |
   - DioClient -> FastAPI backend      |
   - Backend may call cloud VLM        |
        |                              |
        v                              v
BLoC emits state  <-------------------+
        |
        v
UI rebuilds + TTS speaks result
```

**Key guarantee:** Obstacle detection, OCR, currency detection, TTS, settings, and the sync queue all work without a backend. Scene description and cloud face matching require network + backend.

---

## 4. Backend architecture (optional, in `nova_other_sections_backend_ml/backend/`)

FastAPI application with:
- `app/main.py` â€” app factory, CORS, HTTPS redirect in production, DB init
- `app/api/v1/routes/` â€” health, auth, scene, faces, models, logs, emergency
- `app/core/` â€” config (pydantic-settings), security (JWT/bcrypt), deps, crypto, rate_limit
- `app/db/` â€” SQLAlchemy session + models
- `app/services/` â€” scene_service (simulated VLM), model_registry_service, log_service, face_service, emergency_service, auth_service
- `app/schemas/` â€” Pydantic schemas per domain

Dev database: SQLite. Production compose: PostgreSQL. Scene provider defaults to `simulated`.

---

## 5. Android native layer

- `AndroidManifest.xml` â€” permissions: CAMERA, RECORD_AUDIO, ACCESS_FINE/COARSE_LOCATION, INTERNET, VIBRATE, SEND_SMS, FOREGROUND_SERVICE, WAKE_LOCK; `usesCleartextTraffic="false"`
- `MainActivity.kt` â€” `FlutterActivity`
- Namespace: `com.example.the Flutter app` (must change for NetraX)
- minSdk 24, targetSdk from Flutter, compileSdk 36
- Launch theme + mipmap launcher icons + `launch_background.xml` drawable

---

## 6. What must change for NetraX

| Area | Change | Reason |
|------|--------|--------|
| `pubspec.yaml` | `name: netrax_ai` | App identity |
| `AndroidManifest.xml` | `android:label="NetraX"`, new package id, new icon | Branding + Play Store requirements |
| `android/app/build.gradle.kts` | `applicationId` (not `com.example.the Flutter app`) | Unique Play Store ID |
| `main.dart` | `title: 'NetraX'`, new theme palette | Branding |
| `assets/models/` | Add real `.tflite` files | Required for real inference |
| `assets/labels/` | Add Indian rupee labels (if currency trained) | Replace CFA-only labels |
| `injection_container.dart` | Register any new datasources/repositories | DI |
| Core/feature code | Preserve Clean Architecture + BLoC | Minimize rebuild |

**No source code modified yet.** Awaiting approval.

