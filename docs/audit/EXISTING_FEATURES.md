# Existing Features â€” the source repository (source for NetraX)

**Source:** `C:\engazewell-system\dr-ai\the source repository`  
**Classification scale:**
- Fully implemented and verified
- Implemented but not verified (no real device / no real model)
- Partially implemented
- Requires backend
- Requires a new ML model
- Not implemented
- Not feasible within zero-budget constraint

---

## A. Core application infrastructure

| # | Feature | Classification | Evidence / notes |
|---|---------|----------------|------------------|
| A1 | App entry point (main.dart) | Fully implemented | MaterialApp, routes, voice router, theme, floating camera overlay |
| A2 | Clean Architecture + BLoC | Fully implemented | data/domain/presentation layers; GetIt DI in injection_container.dart |
| A3 | Theme (dark, high-contrast capable) | Fully implemented | _buildTheme() in main.dart; ColorScheme seed |
| A4 | Floating camera overlay | Implemented but not verified | Draggable live preview visible on every screen; requires camera permission |
| A5 | Onboarding + permissions | Fully implemented | Requests camera, microphone, location; TTS welcome |
| A6 | Home menu (6 numbered options) | Fully implemented | Grid of Semantics-labelled cards; TalkBack compatible |
| A7 | Settings (speech rate, language, contrast) | Fully implemented | SettingsService backed by SharedPreferences |
| A8 | Local persistence (JSON file) | Implemented but not verified | app_database.dart stores usage events, feedback, sync queue, enrolled contacts |
| A9 | Offline sync queue | Implemented but not verified | SyncService batches + retries when connectivity returns |
| A10 | OTA model hot-swap | Requires backend | ModelUpdateService downloads from /models/latest + SHA-256 verify |

---

## B. Vision / AI features

| # | Feature | Classification | Evidence / notes |
|---|---------|----------------|------------------|
| B1 | Object detection (obstacle) | Partially implemented | TfliteObstacleDatasource exists but **no .tflite committed**; falls back to deterministic simulation. Real inference stubbed. |
| B2 | OCR text recognition | Implemented but not verified | google_mlkit_text_recognition, TextRecognitionScript.latin. Works on-device offline. Latin script only â€” **no Devanagari/Hindi**. |
| B3 | Scene description | Requires backend | SceneRemoteDatasource POSTs image to /scene/describe. Backend scene_service is **simulated only** (brightness/orientation). No on-device VLM. |
| B4 | Currency detection | Partially implemented | TFLite MobileNetV3-Small; labels are **CFA francs (fcfa_500..10000)**, not Indian rupees. **No .tflite committed**; simulation fallback. |
| B5 | Face recognition | Partially implemented | FaceRecognitionDatasource (BlazeFace + MobileFaceNet + cloud match). **No .tflite committed**; local gallery â‰¤20 offline, larger needs cloud. |

---

## C. Voice / audio

| # | Feature | Classification | Evidence / notes |
|---|---------|----------------|------------------|
| C1 | Text-to-speech | Fully implemented | flutter_tts wrapper with priority/interrupt; rate/pitch/volume |
| C2 | Speech input / voice commands | Implemented but not verified | speech_to_text keyword router; English + French keywords. **Offline only if device speech engine has offline pack.** |
| C3 | Voice-guided navigation | Partially implemented | Home menu reads options aloud; voice commands jump to routes |
| C4 | Haptic feedback | Fully implemented | vibration package; critical/warning patterns in obstacle bloc |
| C5 | Hindi voice commands | Not implemented | Router has no Hindi keywords; TTS Hindi depends on device language pack |

---

## D. Accessibility

| # | Feature | Classification | Evidence / notes |
|---|---------|----------------|------------------|
| D1 | TalkBack / screen-reader | Implemented but not verified | Semantics labels, hints, liveRegion, buttons on most widgets; **not tested with actual TalkBack** |
| D2 | Large accessible controls | Fully implemented | Minimum button heights 56â€“60 dp; large text styles |
| D3 | High-contrast mode | Implemented but not verified | Settings toggle exists; theme uses dark color scheme |
| D4 | Adjustable text size | Partially implemented | TextTheme present; no explicit system font-size scaling test |
| D5 | Semantic labels throughout | Implemented but not verified | Most widgets wrapped in Semantics; some gaps likely |
| D6 | Audio feedback for actions | Fully implemented | TTS announcements for start/stop/detect/error |
| D7 | Clear error announcements | Implemented | ObstacleError, CurrencyError states with TTS |

---

## E. Backend (optional, not part of Flutter app)

| # | Feature | Classification | Evidence / notes |
|---|---------|----------------|------------------|
| E1 | FastAPI server | Fully implemented | main.py, routes, services, schemas |
| E2 | Auth (register/login/JWT) | Fully implemented | auth_service, security.py |
| E3 | Scene description endpoint | Requires backend | Simulated provider only |
| E4 | Model registry | Fully implemented | model_registry_service.py |
| E5 | Logs / feedback sync | Fully implemented | log_service, routes |
| E6 | Face matching (cloud) | Requires backend | face_service; large galleries use cloud |
| E7 | Emergency SMS | Partially implemented | emergency_service route; SEND_SMS permission in manifest |
| E8 | PostgreSQL / SQLite DB | Fully implemented | SQLAlchemy models; dev SQLite, compose PostgreSQL |

---

## F. Missing / not implemented (relative to NetraX goals)

| # | Missing feature | Why | Zero-budget path |
|---|-----------------|-----|------------------|
| F1 | Application name "NetraX" | Currently "the original app / the original app Assistive" | Rebrand in Phase 2 |
| F2 | App icon & splash screen (NetraX) | Generic Flutter/the original app icons | Create in Phase 2 |
| F3 | Indian currency recognition | Existing model is CFA francs; relabelling prohibited | Train new TFLite model from Indian rupee dataset (Phase 3) |
| F4 | Hindi OCR (Devanagari) | ML Kit uses TextRecognitionScript.latin only | Verify ML Kit Devanagari support; else document limitation |
| F5 | Hindi TTS / voice commands | Depends on device language packs; router lacks Hindi | Use device Hindi TTS if available; add Hindi keywords |
| F6 | On-device scene description | Backend-dependent; simulated only | Investigate local VLM or document network requirement |
| F7 | Real .tflite models committed | assets/models/ empty (README placeholder) | Train or source redistributable models |
| F8 | Drift/SQLite (actual) | AppDatabase uses JSON file; drift declared but unused | Migrate to Drift in Phase 6 |
| F9 | Production backend URL | the placeholder backend URL is placeholder | Keep backend optional; no production URL hardcoded |
| F10 | Signed release keystore | Release uses debug signing config | Create keystore in Phase 8 |
| F11 | TalkBack real-device testing | Not performed | Test on real Android device in Phase 7 |
| F12 | Offline operation verification | Simulation mode masks real behavior | Test with models bundled + network disabled |

---

## G. Not feasible within zero-budget

| # | Feature | Reason |
|---|---------|--------|
| G1 | Public Google Play Store listing | Requires one-time $25 USD developer fee (not â‚¹0) |
| G2 | Paid cloud AI APIs (OpenAI, Gemini, etc.) | Prohibited by zero-budget rule |
| G3 | Paid model inference / hosting | Prohibited |
| G4 | Claimed accuracy without evaluation | Prohibited by engineering rules |

---

## H. Features to preserve (do not remove)

- All six home-menu modules and routes
- BLoC + Clean Architecture structure
- GetIt dependency injection
- flutter_tts priority/interrupt TTS
- speech_to_text voice command router
- Offline sync queue + retry logic
- Camera floating overlay
- Accessibility semantics (Semantics widgets, liveRegion, hints)
- Existing Flutter tests (alert_suppression_policy_test, widget_test)
- MIT license attribution

---

**No source code modified.** Awaiting approval before Phase 2 branding.

