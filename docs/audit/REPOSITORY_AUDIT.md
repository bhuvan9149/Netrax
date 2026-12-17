# Repository Audit â€” the source repository (source for NetraX)

**Source repository:** https://github.com/BertinAm/the source repository  
**Local clone:** `C:\engazewell-system\dr-ai\the source repository`  
**Audit date:** 2026-12-17  
**Auditor:** Kilo (Senior Flutter / Backend / ML Engineer)

---

## 1. Repository structure (actual files on disk)

```
the source repository/                              # Project root (no .git at this level; git repo is here)
â”œâ”€â”€ LICENSE                                # MIT
â”œâ”€â”€ README.md
â”œâ”€â”€ dl.txt / mobile.txt / srs.txt          # Supporting spec text dumps
â”œâ”€â”€ NOVA_DL_Model_Training_HuggingFace_v1.0.docx.pdf
â”œâ”€â”€ the Flutter app_Implementation_v1.0.docx.pdf
â”œâ”€â”€ NOVA_SRS_v1.0.docx.pdf
â”œâ”€â”€ the Flutter app/                           # Flutter application (the mobile section)
â”‚   â”œâ”€â”€ android/
â”‚   â”‚   â”œâ”€â”€ app/
â”‚   â”‚   â”‚   â”œâ”€â”€ build.gradle.kts           # namespace com.example.the Flutter app, minSdk 24, targetSdk flutter
â”‚   â”‚   â”‚   â”œâ”€â”€ src/main/AndroidManifest.xml
â”‚   â”‚   â”‚   â”œâ”€â”€ src/main/kotlin/com/example/the Flutter app/MainActivity.kt
â”‚   â”‚   â”‚   â””â”€â”€ src/main/res/ (mipmap launcher icons, styles, launch_background)
â”‚   â”‚   â”œâ”€â”€ gradle/, build.gradle.kts, settings.gradle.kts, gradle.properties
â”‚   â”œâ”€â”€ assets/
â”‚   â”‚   â”œâ”€â”€ labels/
â”‚   â”‚   â”‚   â”œâ”€â”€ coco_labels.txt            # 83 classes (COCO + 3 custom)
â”‚   â”‚   â”‚   â””â”€â”€ cfa_labels.txt             # fcfa_500..fcfa_10000 (5 classes)
â”‚   â”‚   â””â”€â”€ models/
â”‚   â”‚       â””â”€â”€ README.md                  # Placeholder â€” NO .tflite files committed
â”‚   â”œâ”€â”€ lib/
â”‚   â”‚   â”œâ”€â”€ main.dart                      # Entry point; MaterialApp, voice router, theme, floating camera overlay
â”‚   â”‚   â”œâ”€â”€ injection_container.dart       # GetIt DI; registers all services/blocs/datasources/usecases
â”‚   â”‚   â”œâ”€â”€ core/
â”‚   â”‚   â”‚   â”œâ”€â”€ camera/camera_service.dart
â”‚   â”‚   â”‚   â”œâ”€â”€ constants/app_constants.dart
â”‚   â”‚   â”‚   â”œâ”€â”€ database/app_database.dart        # JSON file-based local queue (NOT Drift yet)
â”‚   â”‚   â”‚   â”œâ”€â”€ error/failures.dart
â”‚   â”‚   â”‚   â”œâ”€â”€ haptics/haptic_service.dart
â”‚   â”‚   â”‚   â”œâ”€â”€ model_update/model_update_service.dart  # OTA model hot-swap via HTTP + SHA-256
â”‚   â”‚   â”‚   â”œâ”€â”€ network/connectivity_service.dart
â”‚   â”‚   â”‚   â”œâ”€â”€ network/dio_client.dart
â”‚   â”‚   â”‚   â”œâ”€â”€ settings/settings_service.dart    # SharedPreferences (language, rate, contrast)
â”‚   â”‚   â”‚   â”œâ”€â”€ sync/sync_service.dart            # Offline queue + background sync
â”‚   â”‚   â”‚   â”œâ”€â”€ tts/tts_service.dart              # flutter_tts wrapper with priorities
â”‚   â”‚   â”‚   â””â”€â”€ voice/voice_command_service.dart  # speech_to_text keyword router
â”‚   â”‚   â”œâ”€â”€ features/
â”‚   â”‚   â”‚   â”œâ”€â”€ home/ (HomeMenuPage)
â”‚   â”‚   â”‚   â”œâ”€â”€ onboarding/ (OnboardingPage)
â”‚   â”‚   â”‚   â”œâ”€â”€ settings/ (SettingsPage)
â”‚   â”‚   â”‚   â”œâ”€â”€ obstacle_detection/ (data/domain/presentation; TFLite YOLOv8n-style)
â”‚   â”‚   â”‚   â”œâ”€â”€ ocr/ (data/domain/presentation; google_mlkit_text_recognition, Latin script)
â”‚   â”‚   â”‚   â”œâ”€â”€ scene_description/ (data/domain/presentation; REMOTE HTTP to backend)
â”‚   â”‚   â”‚   â”œâ”€â”€ currency_detection/ (data/domain/presentation; TFLite MobileNetV3, CFA)
â”‚   â”‚   â”‚   â””â”€â”€ face_recognition/ (data/domain/presentation; BlazeFace + MobileFaceNet + cloud match)
â”‚   â”‚   â””â”€â”€ test/
â”‚   â”‚       â”œâ”€â”€ alert_suppression_policy_test.dart
â”‚   â”‚       â””â”€â”€ widget_test.dart
â”‚   â”œâ”€â”€ pubspec.yaml                       # Flutter 3.22+, Dart 3.4+, deps listed below
â”‚   â”œâ”€â”€ analysis_options.yaml
â”‚   â”œâ”€â”€ test/, ios/, linux/, macos/, web/, windows/
â”‚   â””â”€â”€ .gitignore
â”œâ”€â”€ nova_other_sections_backend_ml/        # Backend + ML pipeline (NOT part of Flutter app)
â”‚   â”œâ”€â”€ backend/
â”‚   â”‚   â”œâ”€â”€ app/
â”‚   â”‚   â”‚   â”œâ”€â”€ main.py                    # FastAPI app
â”‚   â”‚   â”‚   â”œâ”€â”€ api/v1/routes/ (health, faces, emergency, auth, models, logs, scene)
â”‚   â”‚   â”‚   â”œâ”€â”€ core/ (config, security, deps, crypto, rate_limit)
â”‚   â”‚   â”‚   â”œâ”€â”€ db/ (session, models â€” SQLAlchemy)
â”‚   â”‚   â”‚   â”œâ”€â”€ schemas/ (scene, models, logs, health, faces, emergency, auth)
â”‚   â”‚   â”‚   â””â”€â”€ services/ (scene_service, model_registry_service, log_service,
â”‚   â”‚   â”‚   â”‚                  face_service, emergency_service, auth_service)
â”‚   â”‚   â”œâ”€â”€ tests/test_backend_smoke.py    # pytest smoke tests (SQLite)
â”‚   â”‚   â”œâ”€â”€ requirements.txt (FastAPI, SQLAlchemy, psycopg, python-jose, pytest)
â”‚   â”‚   â”œâ”€â”€ .env.example, Dockerfile, docker-compose.yml, scripts/create_admin.py
â”‚   â”‚   â””â”€â”€ README.md
â”‚   â”œâ”€â”€ ml_pipeline/
â”‚   â”‚   â”œâ”€â”€ configs/ (conversion_manifest.json, publish_manifest.json, obstacle_data.yaml)
â”‚   â”‚   â”œâ”€â”€ labels/ (cfa_labels.txt, coco_labels_extended.txt)
â”‚   â”‚   â”œâ”€â”€ scripts/ (train_currency_distillation, train_obstacle_distillation,
â”‚   â”‚   â”‚             train_face_detection, train_face_embedding, convert_to_tflite,
â”‚   â”‚   â”‚             benchmark_tflite, evaluate_models, generate_model_cards,
â”‚   â”‚   â”‚             kd_trainer, push_to_huggingface, register_model_in_backend)
â”‚   â”‚   â””â”€â”€ requirements.txt (torch, torchvision, transformers, ultralytics, tensorflow, onnx, ...)
â”‚   â”œâ”€â”€ integration/
â”‚   â””â”€â”€ README.md
```

**Key observation:** The git root contains both the Flutter app (`the Flutter app/`) AND the backend/ML pipeline (`nova_other_sections_backend_ml/`). The Flutter app itself does not contain the backend.

---

## 2. Existing technology stack (verified from source)

| Layer | Technology | Version constraint | Notes |
|-------|-----------|-------------------|-------|
| App framework | Flutter | >=3.22.0 | Dart SDK >=3.4.0 <4.0.0 |
| Language | Dart | 3.4+ | |
| State management | flutter_bloc / bloc / equatable | 8.1.6 / 8.1.4 / 2.0.7 | Clean Architecture + BLoC |
| DI | get_it / injectable | 8.0.3 / 2.5.0 | Manual registration in injection_container.dart |
| Camera | camera | ^0.11.0+2 | CameraController, YUV frames |
| Object detection | tflite_flutter | ^0.11.0 | TFLite Interpreter; real inference stubbed (returns simulation) |
| OCR | google_mlkit_text_recognition | ^0.15.0 | TextRecognitionScript.latin only |
| Image processing | image | ^3.3.0 | decode/resize/normalise for currency input |
| TTS | flutter_tts | ^4.2.3 | Android TextToSpeech |
| Speech input | speech_to_text | ^7.4.0 | Android speech recognition; online-dependent |
| Audio | audio_session | ^0.2.1 | |
| Networking | dio | ^5.9.0 | REST client for backend |
| Connectivity | connectivity_plus | ^6.1.5 | |
| Local persistence | drift (declared) but actual impl is JSON file | ^2.28.1 declared | app_database.dart uses JSON file, not Drift codegen |
| SQLite libs | sqlite3_flutter_libs | ^0.5.39 | Declared, unused by current AppDatabase |
| Secure storage | flutter_secure_storage | ^10.3.1 | Declared, registered in DI |
| Prefs | shared_preferences | ^2.1.5 / ^2.5.3 | SettingsService |
| Location | geolocator | ^13.0.4 | Declared, ACCESS_FINE_LOCATION in manifest |
| Permissions | permission_handler | ^12.0.1 | Camera, Microphone, Location |
| Haptics | vibration | ^3.1.3 | |
| Crypto / UUID | crypto, uuid | ^3.0.6 / ^4.5.1 | SHA-256 for model verification |
| i18n | intl | ^0.20.2 | Declared, not visibly used |
| Backend | Python FastAPI | 0.111.0 | In nova_other_sections_backend_ml/backend |
| Backend DB | SQLAlchemy + psycopg (PostgreSQL) / SQLite for dev | 2.0.30 / 3.1.19 | |
| Auth | python-jose (JWT), passlib bcrypt | | |
| ML training | torch, torchvision, timm, ultralytics, transformers, onnx, tensorflow | | In ml_pipeline; datasets NOT present |

---

## 3. Existing working features (verified via source code)

| Feature | Module | Offline? | Status | Evidence |
|---------|--------|----------|--------|----------|
| App entry / theme / navigation | â€” | Yes | Implemented | main.dart, _buildTheme, routes |
| Onboarding + permissions | onboarding | Yes | Implemented | OnboardingPage requests camera/mic/location |
| Home menu (6 numbered options) | home | Yes | Implemented | HomeMenuPage with TalkBack semantics |
| Settings (rate, language, contrast) | settings | Yes | Implemented | SettingsPage, SettingsService (SharedPreferences) |
| TTS with priority/interrupt | core | Yes | Implemented | tts_service.dart, flutter_tts |
| Voice commands (keyword router) | core/voice | Partial* | Implemented | voice_command_service.dart, speech_to_text |
| Camera preview overlay | core/camera | Yes | Implemented | camera_service.dart, floating overlay in main.dart |
| Obstacle detection (simulated) | MOD-01 | Yes | Partially implemented | TfliteObstacleDatasource falls back to simulation; no .tflite committed |
| OCR text recognition | MOD-02 | Yes | Implemented (Latin only) | MlKitOcrDatasource, TextRecognitionScript.latin |
| Scene description | MOD-03 | No (cloud) | Implemented | SceneRemoteDatasource POSTs image to /scene/describe |
| Currency detection (CFA francs) | MOD-04 | Yes | Partially implemented | TFLite MobileNetV3, CFA labels; no .tflite committed; simulation fallback |
| Face recognition (enroll + match) | MOD-05 | Partial | Implemented | FaceRecognitionDatasource (local + cloud match); no .tflite committed |
| Local persistence (usage/feedback/sync queue) | core | Yes | Implemented | app_database.dart (JSON file) |
| Offline sync queue | core/sync | Yes | Implemented | SyncService batches and retries when connectivity returns |
| OTA model update | core/model_update | No (needs network) | Implemented | ModelUpdateService downloads + SHA-256 verify from /models/latest |
| Backend API (auth, scene, models, logs, faces, emergency) | backend | No | Implemented | FastAPI app + routes + services + smoke tests |
| ML training pipeline | ml_pipeline | No (needs GPU/datasets) | Implemented (simulation mode) | train_*.py scripts with --simulate |

\*Speech input relies on the device's installed speech engine; offline only if the engine has an offline language pack.

**Features verified as NOT actually running real ML:** Object detection, currency detection, and face recognition all fall back to deterministic simulation because no `.tflite` model files are committed to `assets/models/`. The OCR path is the only one that performs real on-device inference (when not simulated).

---

## 4. Backend status

A Python FastAPI backend **exists** under `nova_other_sections_backend_ml/backend/`. It is **not** part of the Flutter app directory.

- Framework: FastAPI 0.111.0, Uvicorn
- Routes (v1): `/health`, `/auth/*` (register/login/refresh), `/scene/describe`, `/faces/match`, `/models/latest`, `/models/register`, `/logs/sync`, `/logs/feedback/sync`, `/emergency/*`
- DB: SQLAlchemy models; dev default SQLite (`nova_dev.db`), compose default PostgreSQL
- Auth: JWT (access + refresh), bcrypt password hashing, refresh-token hashing
- Scene service: **simulated only** â€” returns brightness/orientation description; integration point for a real VLM (BLIP-2/LLaVA) is documented but not wired
- Model registry: registers/hot-swaps TFLite models via checksum + download_url
- Tests: `test_backend_smoke.py` (pytest, SQLite, TestClient)
- Configuration: `.env.example` with placeholder/insecure secrets (`change-me-...`, all-A AES key)

**Backend is optional for core offline features.** The Flutter app defaults to `the simulation flag=true` and `API_BASE_URL=https://the placeholder backend URL` (a placeholder URL that does not exist). Scene description and cloud face matching require the backend; everything else works offline.

---

## 5. ML model status

| Model | Intended classes | File committed? | Format | Real inference? |
|-------|-----------------|-----------------|--------|-----------------|
| Obstacle detection | 83 COCO + 3 custom | NO | TFLite (YOLOv8n/SSD INT8) | NO â€” simulation fallback |
| Currency detection | 5 CFA (fcfa_500..10000) | NO | TFLite (MobileNetV3-Small INT8) | NO â€” simulation fallback |
| Face detection | â€” | NO | TFLite (BlazeFace INT8) | NO |
| Face embedding | â€” | NO | TFLite (MobileFaceNet INT8) | NO |
| OCR | Latin script | N/A (ML Kit SDK) | On-device SDK | YES (when not simulated) |

**Critical finding:** No trained `.tflite` model files exist in the repository. `assets/models/` contains only a README placeholder. The app is designed to run in simulation mode by default. Models must be trained/converted via `ml_pipeline/` (requires datasets + GPU) or downloaded via OTA from a backend/HuggingFace that does not exist in this repo.

The `labels/cfa_labels.txt` confirms the currency model is trained on **CFA francs (Cameroon)**, not Indian rupees. Relabelling CFA outputs as rupees would violate the project's engineering rules.

---

## 6. Dependency and licensing risks

| Dependency | License | Cost | API key? | Internet? | Offline? | Risk |
|------------|---------|------|----------|-----------|----------|------|
| Flutter framework | BSD-like | Free | No | No (build) | Yes | None |
| flutter_bloc / bloc / equatable | MIT | Free | No | No | Yes | None |
| get_it / injectable | MIT | Free | No | No | Yes | None |
| camera | BSD | Free | No | No | Yes | None |
| tflite_flutter | Apache 2.0 | Free | No | No | Yes | None |
| google_mlkit_text_recognition | Google ToS | Free | No | No | Yes | Subject to Google ML Kit terms |
| image | MIT | Free | No | No | Yes | None |
| flutter_tts | MIT | Free | No | No | Yes | Depends on device TTS engine/lang packs |
| speech_to_text | MIT | Free | No | Yes (typically) | Partial | Offline only if device speech pack installed |
| dio | MIT | Free | No | Yes (for backend calls) | No for sync | None |
| connectivity_plus | MIT | Free | No | No | Yes | None |
| shared_preferences | BSD | Free | No | No | Yes | None |
| flutter_secure_storage | MIT | Free | No | No | Yes | None |
| permission_handler | MIT | Free | No | No | Yes | None |
| vibration | MIT | Free | No | No | Yes | None |
| crypto / uuid | MIT / BSD | Free | No | No | Yes | None |
| drift / sqlite3_flutter_libs | Various (BSD/MIT) | Free | No | No | Yes | drift declared but unused |
| FastAPI | MIT | Free | No | Yes (server) | N/A | Backend only |
| SQLAlchemy / psycopg | MIT | Free | No | No | N/A | Backend only |
| python-jose / passlib / cryptography | MIT | Free | No | No | N/A | Backend only |
| torch / torchvision / timm / ultralytics / transformers / onnx / tensorflow | Various (BSD/MIT/Apache) | Free | No | No (training local) | N/A | ML pipeline only, needs GPU |

**No paid dependencies detected.** All Flutter dependencies are free/OSS. The backend is free to self-host. The ML pipeline is free to run locally but needs datasets and GPU time.

**Licensing note:** Google ML Kit is free but subject to Google's terms of service; redistribution is via the Flutter package (no separate key). TFLite models trained by the project team are owned by the team. The COCO labels and YOLOv8 architecture are openly usable.

---

## 7. Zero-budget feasibility

**Feasible: Yes, with conditions.**

- Core offline features (object detection, OCR, TTS, currency, settings, voice commands) can run at â‚¹0 using on-device TFLite + ML Kit + Android TTS.
- Scene description currently requires the backend (cloud-assisted). To keep â‚¹0 and offline-first, scene description must either (a) use an on-device VLM (not currently integrated), or (b) be clearly marked as requiring internet/backend.
- The placeholder backend URL `https://the placeholder backend URL` does not resolve; no production backend is provided.
- No `.tflite` models are committed â€” models must be trained locally (free tools) or bundled from a redistributable source.
- Indian currency recognition is **not** present; the existing model is CFA francs. A new Indian currency model must be trained from a legally usable dataset (â‚¹0, e.g., self-collected or open dataset).
- Hindi language support: TTS and speech recognition depend on device-installed language packs; not guaranteed offline. ML Kit Latin script OCR does not cover Devanagari/Hindi.

**Cost risks:** None mandatory. Google Play Store publishing requires a one-time $25 USD developer fee (not â‚¹0) if public Play distribution is required. GitHub Releases distribution is free.

---

## 8. Recommended implementation phases

1. **Phase 1 â€” Audit** (this document set): complete. Awaiting approval.
2. **Phase 2 â€” Branding:** Rename to NetraX, app icon, splash screen, color palette, accessible typography, home screen, loading/error states.
3. **Phase 3 â€” Core AI:** Object detection (bundle a redistributable TFLite model), OCR (add Hindi/Devanagari script if ML Kit supports; else English only), scene understanding (offline alternative or clear network requirement), Indian currency (train new model or document inability), voice assistant (Hindi/English commands).
4. **Phase 4 â€” Accessibility:** TalkBack, large controls, high contrast, semantic labels, voice-guided navigation.
5. **Phase 5 â€” Backend:** Keep optional; preserve existing FastAPI; ensure offline features work without it.
6. **Phase 6 â€” Database/Security:** Migrate JSON store to Drift/SQLite; remove hardcoded secrets; permission explanations.
7. **Phase 7 â€” Testing:** flutter doctor/analyze/test, pytest, functional tests, TEST_REPORT.md, KNOWN_LIMITATIONS.md, BUG_REPORT.md.
8. **Phase 8 â€” Android build:** signing keystore, release APK + AAB, no debug settings, no secrets.
9. **Phase 9 â€” Distribution:** GitHub Releases (free); document Play Store $25 fee if required.
10. **Phase 10 â€” MCA documentation:** abstract, objectives, architecture, UML, testing, limitations, future scope, conclusion, references.

---

## 9. Estimated development effort

| Phase | Effort | Dependencies |
|-------|--------|--------------|
| Phase 1 Audit | Done | â€” |
| Phase 2 Branding | 3â€“5 days | â€” |
| Phase 3 Core AI | 2â€“4 weeks | Model acquisition/training; Hindi OCR/TTS verification |
| Phase 4 Accessibility | 1â€“2 weeks | TalkBack testing on real device |
| Phase 5 Backend | 3â€“5 days (optional) | Existing FastAPI preserved |
| Phase 6 DB/Security | 3â€“5 days | Drift migration |
| Phase 7 Testing | 1â€“2 weeks | Real Android device |
| Phase 8 Build | 2â€“3 days | Signing keystore |
| Phase 9 Distribution | 1â€“2 days | GitHub Releases |
| Phase 10 Docs | 1 week | â€” |

**Total estimated:** ~8â€“12 weeks part-time, or ~4â€“6 weeks full-time. Heavily dependent on acquiring/training an Indian currency TFLite model and verifying offline Hindi TTS/OCR on target devices.

---

**No source code has been modified.** Awaiting your approval before beginning Phase 2 (branding) and major modifications.

