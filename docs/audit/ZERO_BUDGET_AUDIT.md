# Zero-Budget Audit â€” NetraX

**Constraint:** Development budget â‚¹0. No mandatory paid services, subscriptions, API keys, cloud hosting, or commercial AI APIs.  
**Project:** NetraX (based on the source repository)  
**Date:** 2026-12-17

---

## Requirement

For every library, model, dataset, and dependency:
1. Verify license
2. Verify redistribution rights
3. Check commercial usage permission
4. Check internet connectivity requirement
5. Check API-key requirement
6. Check usage limits / payment
7. Document limitations

Do not describe a service as free merely because it has a free trial.

---

## A. Mandatory runtime components (Android app)

| # | Technology | Purpose | License | Cost | API-key? | Internet? | Offline support | Redistribution restrictions | Potential future cost |
|---|------------|---------|---------|------|----------|-----------|-----------------|----------------------------|-----------------------|
| 1 | Flutter framework | Android app UI | BSD-like | Free | No | No | Yes | None | None |
| 2 | Dart language | App logic | BSD | Free | No | No | Yes | None | None |
| 3 | flutter_bloc / bloc / equatable | State management | MIT | Free | No | No | Yes | None | None |
| 4 | get_it / injectable | Dependency injection | MIT | Free | No | No | Yes | None | None |
| 5 | camera | Camera preview/frames | BSD | Free | No | No | Yes | None | None |
| 6 | tflite_flutter | On-device ML inference | Apache 2.0 | Free | No | No | Yes | None | None |
| 7 | google_mlkit_text_recognition | On-device OCR | Google ToS | Free | No | No | Yes | Via pub package; subject to Google ML Kit terms of service | None (free tier) |
| 8 | image | Image processing | MIT | Free | No | No | Yes | None | None |
| 9 | flutter_tts | Text-to-speech | MIT | Free | No | No | Yes* | None | None |
| 10 | speech_to_text | Speech input | MIT | Free | No | Yes (typical) | Partial* | None | None |
| 11 | dio | HTTP client (backend only) | MIT | Free | No | Yes | No | None | None |
| 12 | connectivity_plus | Network status | MIT | Free | No | No | Yes | None | None |
| 13 | shared_preferences | Settings | BSD | Free | No | No | Yes | None | None |
| 14 | flutter_secure_storage | Secure storage | MIT | Free | No | No | Yes | None | None |
| 15 | permission_handler | Permissions | MIT | Free | No | No | Yes | None | None |
| 16 | vibration | Haptics | MIT | Free | No | No | Yes | None | None |
| 17 | crypto / uuid | Checksums / IDs | MIT/BSD | Free | No | No | Yes | None | None |
| 18 | Drift / sqlite3_flutter_libs | Local DB (declared) | BSD/MIT | Free | No | No | Yes | None | None |

\* flutter_tts offline support depends on device-installed TTS engine and language packs.  
\* speech_to_text offline support depends on device speech-recognition language packs; typically requires internet unless an offline pack is installed.

---

## B. ML models (to be bundled)

| # | Technology | Purpose | License | Cost | API-key? | Internet? | Offline support | Redistribution restrictions | Potential future cost |
|---|------------|---------|---------|------|----------|-----------|-----------------|----------------------------|-----------------------|
| 19 | Obstacle detection TFLite (team-trained) | Object detection | TBD (team-trained) | Free if self-trained | No | No | Yes | None if self-trained | None |
| 20 | Currency detection TFLite (team-trained, INR) | Indian currency | TBD (team-trained) | Free if self-trained | No | No | Yes | None if self-trained | None |
| 21 | Face detection TFLite (team-trained) | Face localisation | TBD | Free if self-trained | No | No | Yes | None if self-trained | None |
| 22 | Face embedding TFLite (team-trained) | Face matching | TBD | Free if self-trained | No | No | Yes | None if self-trained | None |
| 23 | ML Kit OCR runtime | Text recognition | Google ToS | Free | No | No | Yes | Via pub | None |

**Note:** No `.tflite` files are currently committed to `assets/models/`. Models must be trained via the free `ml_pipeline/` (torch, ultralytics, tensorflow, onnx â€” all free/OSS) or sourced from redistributable open models before real inference works.

---

## C. Backend (optional, self-hosted)

| # | Technology | Purpose | License | Cost | API-key? | Internet? | Offline support | Redistribution restrictions | Potential future cost |
|---|------------|---------|---------|------|----------|-----------|-----------------|----------------------------|-----------------------|
| 24 | FastAPI + Uvicorn | Optional backend API | MIT/BSD | Free | No | Yes (server) | N/A | None | None (self-hosted) |
| 25 | SQLAlchemy + SQLite/PostgreSQL | Backend DB | MIT/LGPL | Free | No | No | N/A | None | None |
| 26 | python-jose / passlib / cryptography | Auth / encryption | MIT/BSD | Free | No | No | N/A | None | None |

**Backend is optional.** Core offline features (object detection, OCR, currency, TTS, settings, voice) work without it. Scene description and cloud face matching require the backend.

---

## D. Model development / training (build-time only)

| # | Technology | Purpose | License | Cost | API-key? | Internet? | Notes |
|---|------------|---------|---------|------|----------|-----------|-------|
| 27 | torch / torchvision / timm / ultralytics / tensorflow / onnx | Model training + TFLite conversion | Various (MIT/BSD/Apache/AGPL) | Free | No | No (local) | ultralytics AGPL â€” relevant only if redistributing training code commercially; not the Android app |
| 28 | Datasets | Model training | Depends on source | Free if self-collected/open | No | No | Must verify license of any third-party dataset |

---

## E. Distribution

| # | Technology | Purpose | License | Cost | API-key? | Internet? | Offline support | Redistribution restrictions | Potential future cost |
|---|------------|---------|---------|------|----------|-----------|-----------------|----------------------------|-----------------------|
| 29 | GitHub Releases | APK/AAB distribution | GitHub ToS | Free | No | Yes (upload) | N/A | None | None |
| 30 | Google Play Store | Public listing | Google | $25 USD one-time | No | Yes | N/A | Google developer terms | $25 one-time developer fee (NOT â‚¹0) |

**Zero-budget distribution path:** GitHub Releases (free).  
**Non-zero path:** Public Google Play Store requires a one-time $25 USD developer registration fee.

---

## F. Components NOT yet verified as zero-budget

| # | Component | Concern | Required action |
|---|-----------|---------|-----------------|
| F1 | Obstacle TFLite model | Not committed; must be trained | Train via ml_pipeline or bundle redistributable model |
| F2 | Currency TFLite model | Not committed; CFA labels only | Train Indian rupee model from legally usable dataset |
| F3 | Face TFLite models | Not committed | Train or remove face feature |
| F4 | Hindi OCR (Devanagari) | ML Kit uses Latin script only | Verify ML Kit Devanagari support; else document English-only |
| F5 | Hindi TTS / offline speech | Device-dependent language packs | Test on target device; announce when unavailable |
| F6 | Third-party dataset for currency | License must permit redistribution/training | Use self-collected or openly licensed dataset |

---

## G. Zero-budget feasibility verdict

**Feasible: Yes.**

- All mandatory Flutter/Dart dependencies are free, require no API key, and work offline.
- The backend is optional and self-hostable at no cost.
- Model training toolchain is free and local.
- Distribution via GitHub Releases is free.

**Conditions to maintain â‚¹0:**
1. Do not introduce paid APIs or cloud services.
2. Do not hardcode a production backend URL that requires paid hosting.
3. Do not publish to public Google Play Store unless the $25 fee is accepted (use GitHub Releases instead).
4. Train models locally; do not use paid model inference services.
5. Verify any third-party dataset license before use.

**Not yet confirmed (requires testing):**
- Offline Hindi TTS and speech recognition on target devices.
- Real TFLite inference performance on target Android devices.
- ML Kit Devanagari/Hindi OCR support.


