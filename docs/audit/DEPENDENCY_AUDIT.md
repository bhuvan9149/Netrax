# Dependency Audit â€” NetraX

**Source:** `C:\engazewell-system\dr-ai\the source repository\the Flutter app/pubspec.yaml` and `nova_other_sections_backend_ml/`  
**Goal:** Verify every library/model/dependency for license, cost, API-key need, internet need, offline support, redistribution rights, and future cost.

---

## A. Flutter / Dart dependencies (pubspec.yaml)

| Dependency | Purpose | License | Cost | API key? | Internet? | Offline support | Redistribution OK? | Future cost risk | Notes |
|------------|---------|---------|------|----------|-----------|-----------------|--------------------|------------------|-------|
| flutter | UI framework | BSD-like | Free | No | No | Yes | Yes | None | Google-maintained, free |
| cupertino_icons | iOS-style icons | MIT | Free | No | No | Yes | Yes | None | |
| flutter_bloc / bloc / equatable | State management | MIT | Free | No | No | Yes | Yes | None | |
| get_it / injectable | DI | MIT | Free | No | No | Yes | Yes | None | |
| camera | Camera access | BSD | Free | No | No | Yes | Yes | None | |
| google_mlkit_text_recognition | OCR (on-device) | Google ToS | Free | No | No | Yes | Yes (via pub) | Low | Subject to Google ML Kit terms; Latin script only in current code |
| tflite_flutter | TFLite inference | Apache 2.0 | Free | No | No | Yes | Yes | None | |
| image | Image decode/resize | MIT | Free | No | No | Yes | Yes | None | Used for currency input prep |
| flutter_tts | TTS | MIT | Free | No | No | Yes* | Yes | None | *Depends on device TTS engine + installed language packs |
| speech_to_text | Speech input | MIT | Free | No | Yes (typical) | Partial* | Yes | None | *Offline only if device speech pack installed |
| audio_session | Audio session | MIT | Free | No | No | Yes | Yes | None | |
| dio | HTTP client | MIT | Free | No | Yes (for backend) | No for sync | Yes | None | Backend only |
| connectivity_plus | Connectivity | MIT | Free | No | No | Yes | Yes | None | |
| drift | Local DB (declared) | Various | Free | No | No | Yes | Yes | None | Declared, not actually used (AppDatabase uses JSON) |
| sqlite3_flutter_libs | SQLite libs | BSD/MIT | Free | No | No | Yes | Yes | None | Declared, unused |
| path_provider | File paths | MIT | Free | No | No | Yes | Yes | None | |
| path | Path manipulation | BSD | Free | No | No | Yes | Yes | None | |
| shared_preferences | Settings | BSD | Free | No | No | Yes | Yes | None | |
| flutter_secure_storage | Secure storage | MIT | Free | No | No | Yes | Yes | None | |
| geolocator | Location | MIT | Free | No | No | Yes | Yes | None | Declared; location used for emergency |
| permission_handler | Permissions | MIT | Free | No | No | Yes | Yes | None | |
| vibration | Haptics | MIT | Free | No | No | Yes | Yes | None | |
| dartz | Functional types | MIT | Free | No | No | Yes | Yes | None | |
| rxdart | Reactive streams | BSD | Free | No | No | Yes | Yes | None | |
| logger | Logging | MIT | Free | No | No | Yes | Yes | None | |
| uuid | UUIDs | MIT | Free | No | No | Yes | Yes | None | |
| intl | i18n | BSD | Free | No | No | Yes | Yes | None | Declared, minimally used |
| crypto | SHA-256 | BSD | Free | No | No | Yes | Yes | None | Model checksum verification |

**Dev dependencies:** flutter_test, flutter_lints, build_runner, drift_dev, injectable_generator, bloc_test, mocktail â€” all free/OSS.

**Verdict:** All Flutter dependencies are free, require no API key, work offline (except backend-dependent sync/OTA), and are redistributable. **Zero cost.**

---

## B. Backend dependencies (FastAPI, nova_other_sections_backend_ml/backend/requirements.txt)

| Dependency | Purpose | License | Cost | API key? | Internet? | Notes |
|------------|---------|---------|------|----------|-----------|-------|
| fastapi | Web framework | MIT | Free | No | No | Self-hosted |
| uvicorn | ASGI server | BSD | Free | No | No | Self-hosted |
| python-multipart | Form parsing | MIT | Free | No | No | |
| SQLAlchemy | ORM | MIT | Free | No | No | Dev SQLite; prod PostgreSQL |
| psycopg | PostgreSQL driver | LGPL | Free | No | No | Optional (SQLite default) |
| pydantic-settings | Config | MIT | Free | No | No | |
| python-jose | JWT | MIT | Free | No | No | |
| passlib / bcrypt | Password hashing | BSD-ish / MIT | Free | No | No | |
| cryptography | AES / crypto | BSD/Apache | Free | No | No | |
| Pillow | Image | BSD | Free | No | No | Scene image compression |
| numpy | Math | BSD | Free | No | No | |
| email-validator | Validation | MIT | Free | No | No | |
| httpx | HTTP client | MIT | Free | No | No (outbound calls) | |
| pytest | Testing | MIT | Free | No | No | |

**Verdict:** All backend deps are free, self-hostable, no API keys. **Zero cost.**

---

## C. ML pipeline dependencies (nova_other_sections_backend_ml/ml_pipeline/requirements.txt)

Used only for model training/conversion, not shipped in the app.

| Dependency | License | Cost | Notes |
|------------|---------|------|-------|
| torch / torchvision | BSD | Free | Local training |
| timm | MIT | Free | Model architectures |
| ultralytics | AGPL | Free | YOLOv8 â€” check redistribution for commercial use |
| transformers | Apache 2.0 | Free | |
| onnx / onnxruntime | Apache/MIT | Free | Conversion |
| tensorflow | Apache 2.0 | Free | TFLite conversion |
| onnx-tf | Apache 2.0 | Free | |
| opencv-python | Apache 2.0 | Free | |
| Pillow, numpy, matplotlib, scikit-learn, tqdm, wandb, PyYAML, requests, huggingface_hub, datasets, albumentations | Various (MIT/BSD/Apache) | Free | wandb requires account but optional |

**Verdict:** All free for local model development. **Zero cost.** Ultralytics AGPL is a consideration only if redistributing training code commercially â€” not relevant to the Android app itself.

---

## D. ML models (actual files)

| Model | File committed? | License | Cost | Offline? | Notes |
|-------|----------------|---------|------|----------|-------|
| Obstacle detection (YOLOv8n INT8) | NO | To be determined by team-trained model | Free if self-trained | Yes | Must be trained/converted via ml_pipeline; assets/models/ is empty |
| Currency detection (MobileNetV3 INT8) | NO | To be determined | Free if self-trained | Yes | Labels are CFA francs â€” NOT Indian rupees |
| Face detection (BlazeFace INT8) | NO | To be determined | Free if self-trained | Yes | |
| Face embedding (MobileFaceNet INT8) | NO | To be determined | Free if self-trained | Yes | |
| OCR | ML Kit SDK (runtime) | Google ToS | Free | Yes | Latin script only |

**Critical gap:** No `.tflite` model files are committed. Real inference cannot run until models are trained or sourced. This is a build-time task, not a runtime dependency cost.

---

## E. Zero-budget risk summary

| Risk | Severity | Mitigation |
|------|----------|------------|
| No `.tflite` models committed | High | Train models via ml_pipeline (free, local) or bundle a redistributable open model before Phase 3 |
| Currency model is CFA, not INR | High | Train new Indian rupee model from a legally usable dataset; never relabel CFA outputs |
| ML Kit OCR Latin only | Medium | Hindi/Devanagari OCR may not be available; document limitation, English-only fallback |
| Offline TTS/Hindi not guaranteed | Medium | Depends on device language packs; announce when Hindi pack missing |
| Backend URL is placeholder | Low | Backend optional; core features work offline |
| Public Google Play Store | Medium | $25 one-time developer fee if public Play listing required; GitHub Releases is free |

**No mandatory paid dependencies identified.** The project can meet the â‚¹0 requirement for development and distribution via GitHub Releases. The only non-zero cost is the optional $25 Google Play developer fee.


