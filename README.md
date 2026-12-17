# NetraX â€” Offline-First AI Vision & Voice Assistant (Flutter/Dart)

This is the **mobile-side implementation** of NetraX, an offline-first Android accessibility application for visually impaired people. It provides camera-based object detection, text recognition (OCR), scene understanding, Indian currency recognition, and voice interaction â€” all running on-device where possible.

- Flutter 3.22+ / Dart 3.4+
- Android API 24+
- Clean Architecture + BLoC + GetIt dependency injection
- `flutter_bloc`, `get_it`, `dio`, `camera`, `flutter_tts`, `speech_to_text`, `google_mlkit_text_recognition`, `tflite_flutter`, `image`
- Offline-first: obstacle detection, OCR, Indian currency detection
- On-device TFLite inference for vision models
- Google ML Kit for OCR (on-device)
- Android native TTS and speech recognition
- Local SQLite/Drift persistence for settings only
- Optional Python FastAPI backend (scene description, model registry) â€” core features work without it
- TalkBack-compatible accessibility: semantic labels, live regions, high-contrast theme, large controls

The app runs in **simulation mode by default** so flows can be demonstrated before trained `.tflite` files are bundled.

## Run in simulation mode

```bash
flutter pub get
flutter run --dart-define=NETRAX_SIMULATED=true
```

Simulation mode provides realistic demo outputs for obstacle alerts, OCR reading, scene description, currency recognition, and face enrolment.

## Run with real models

1. Place trained models in `assets/models/`:
   - `obstacle_detection_v1.tflite`
   - `currency_detection_v1.tflite` (Indian rupee denominations)
   - `face_detection_blazeface.tflite`
   - `face_embedding_mobilefacenet.tflite`

2. Keep labels in `assets/labels/`:
   - `coco_labels.txt`
   - `inr_labels.txt` (Indian rupee denominations)

3. Run with simulation disabled:
   ```bash
   flutter run --dart-define=NETRAX_SIMULATED=false
   ```

## Project structure

```text
lib/
â”œâ”€â”€ core/
â”‚   â”œâ”€â”€ camera/
â”‚   â”œâ”€â”€ constants/
â”‚   â”œâ”€â”€ database/
â”‚   â”œâ”€â”€ error/
â”‚   â”œâ”€â”€ haptics/
â”‚   â”œâ”€â”€ model_update/
â”‚   â”œâ”€â”€ network/
â”‚   â”œâ”€â”€ sync/
â”‚   â”œâ”€â”€ tts/
â”‚   â””â”€â”€ voice/
â”œâ”€â”€ features/
â”‚   â”œâ”€â”€ currency_detection/
â”‚   â”œâ”€â”€ face_recognition/
â”‚   â”œâ”€â”€ home/
â”‚   â”œâ”€â”€ ocr/
â”‚   â”œâ”€â”€ onboarding/
â”‚   â”œâ”€â”€ obstacle_detection/
â”‚   â”œâ”€â”€ scene_description/
â”‚   â””â”€â”€ settings/
â””â”€â”€ main.dart
```

## Important notes

- `lib/core/constants/app_constants.dart` contains model paths, thresholds, and endpoint paths.
- TFLite data sources catch model-load failures and fall back to simulation, so the app remains demonstrable without model files.
- Preprocessing/postprocessing integration points:
  - `lib/features/obstacle_detection/data/datasources/tflite_obstacle_datasource.dart`
  - `lib/features/currency_detection/data/datasources/tflite_currency_datasource.dart`
  - `lib/features/face_recognition/data/datasources/face_recognition_datasource.dart`
- `lib/core/database/app_database.dart` is a local JSON persistence adapter. A Drift/SQLite schema reference is in `docs/DRIFT_INTEGRATION.md`.
- `lib/core/model_update/model_update_service.dart` implements model download + SHA-256 verification.
- Raw camera frames are processed on-device; nothing is uploaded without explicit consent.

## Accessibility

- TalkBack-compatible semantic labels and hints
- High-contrast dark theme (green brand palette)
- Large accessible touch targets (min 56 dp)
- Adjustable speech rate and language (Hindi/English)
- Voice-guided navigation via microphone commands

## Privacy

No personal information is collected or stored on servers. Camera images and microphone audio are processed locally on the device only. See `PRIVACY_POLICY.md`.

---

**NetraX is a supplementary vision aid. It is not a replacement for a white cane, guide dog, or other established mobility assistance.**

