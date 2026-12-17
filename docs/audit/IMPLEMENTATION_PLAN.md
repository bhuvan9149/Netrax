# Implementation Plan â€” NetraX

**Source:** the source repository audit (`C:\engazewell-system\dr-ai\the source repository`)  
**Working directory:** `C:\engazewell-system\netrax-ai`  
**Status:** Awaiting approval before source modification  
**Constraint:** â‚¹0 zero-budget; no paid APIs, no cloud dependency for core features

---

## Prerequisites (before any code change)

- [ ] Flutter SDK installed (not currently present on this machine â€” `flutter` command not found)
- [ ] Android Studio / Android SDK with API 24+
- [ ] Python 3.10+ (for backend, optional)
- [ ] Real Android device for testing (strongly recommended)
- [ ] User approval of this plan and the audit documents

---

## Phase 0 â€” Environment setup (no source changes)

| Task | Details | Effort |
|------|---------|--------|
| Install Flutter | Stable channel, Flutter 3.22+, Dart 3.4+ | 1 day |
| Install Android SDK | API 24 min, API 36 compile | 0.5 day |
| Verify `flutter doctor` | No missing dependencies | 0.5 day |
| Create NetraX project folder | Copy the Flutter app as base; init git branch `dev/netrax-ai` | 0.5 day |

---

## Phase 1 â€” Audit (COMPLETE)

Documents created in `C:\engazewell-system\netrax-ai/docs/audit/`:
1. `REPOSITORY_AUDIT.md`
2. `EXISTING_FEATURES.md`
3. `ARCHITECTURE.md`
4. `DEPENDENCY_AUDIT.md`
5. `ZERO_BUDGET_AUDIT.md`
6. `MISSING_COMPONENTS.md`
7. `IMPLEMENTATION_PLAN.md`

**Status:** Complete. Awaiting user approval.

---

## Phase 2 â€” Branding (NetraX)

**Goal:** Rebrand without removing working features. Preserve Clean Architecture + BLoC.

| Task | File(s) | Effort |
|------|---------|--------|
| Rename app to "NetraX" | `pubspec.yaml` (`name: netrax_ai`), `main.dart` (`title`), `AndroidManifest.xml` (`android:label`) | 0.5 day |
| Change application ID | `android/app/build.gradle.kts` (`applicationId`, not `com.example.the Flutter app`) | 0.5 day |
| App icon (all densities) | `android/app/src/main/res/mipmap-*/ic_launcher.png` + adaptive icon | 1 day |
| Splash screen | `android/app/src/main/res/drawable/launch_background.xml` + styles | 1 day |
| Color palette | `main.dart` `_buildTheme()` â€” accessible high-contrast seed | 1 day |
| Accessible typography | `main.dart` TextTheme â€” larger base sizes | 0.5 day |
| Improved home screen | `lib/features/home/presentation/pages/home_menu_page.dart` | 1 day |
| Loading & error states | All feature pages â€” Semantics liveRegion, error announcements | 1 day |

**Exit criteria:** App builds; name/icon/splash reflect NetraX; no existing feature removed.

---

## Phase 3 â€” Core AI features

### A. Object detection

| Task | Details | Effort |
|------|---------|--------|
| Bundle `.tflite` model | Train via `ml_pipeline/train_obstacle_distillation.py` or source redistributable open model; copy to `assets/models/obstacle_detection_v1.tflite` | 3â€“5 days |
| Wire real inference | Replace `_runRealInference` stub in `tflite_obstacle_datasource.dart` with proper YOLO/SSD decode + NMS | 2 days |
| Labels | `assets/labels/coco_labels.txt` already present (83 classes) | 0 day |
| Confidence handling | Use `obstacleConfidenceThreshold = 0.55`; skip low-confidence | 0.5 day |
| Duplicate suppression | `AlertSuppressionPolicy` already present (2s) | 0 day |
| Spoken object names | `obstacle.alertText` + TTS in bloc | 0.5 day |
| Document classes | List 83 classes + limitations in docs | 0.5 day |

### B. OCR â€” text recognition

| Task | Details | Effort |
|------|---------|--------|
| Verify ML Kit scripts | Confirm `google_mlkit_text_recognition` Devanagari support; add `TextRecognitionScript.devanagari` if available | 1 day |
| Hindi OCR | If supported, add Hindi language option; else document English-only limitation | 1 day |
| Read aloud | OCR result -> TTS (already wired in ocr_bloc) | 0.5 day |
| Repeat reading | Add repeat button / voice command | 0.5 day |
| Consent notice | No image upload without explicit consent (OCR is on-device) | 0.5 day |

### C. Scene understanding

| Task | Details | Effort |
|------|---------|--------|
| Inspect on-device VLM options | Check size, RAM, CPU, Android compatibility, offline inference | 2 days |
| Decision | If feasible: integrate on-device VLM. If not: document network requirement, keep backend as optional, clear offline error | 2 days |
| Implement | Backend call already wired (`SceneRemoteDatasource`); add connectivity check + fallback message | 1 day |

### D. Indian currency recognition

| Task | Details | Effort |
|------|---------|--------|
| Inspect existing model | Confirmed CFA francs (fcfa_500..10000) â€” do NOT relabel | 0 day (done in audit) |
| Source dataset | Legally usable Indian rupee denomination dataset (self-collected or open) | 2â€“4 days |
| Train model | `ml_pipeline/train_currency_distillation.py` (MobileNetV3-Small, free, local) | 3â€“5 days |
| Convert to TFLite | `ml_pipeline/scripts/convert_to_tflite.py` | 1 day |
| Evaluate | `ml_pipeline/scripts/evaluate_models.py` on separate test data; document accuracy | 2 days |
| Bundle model | `assets/models/currency_detection_v1.tflite` + `assets/labels/inr_labels.txt` | 0.5 day |
| Wire inference | `tflite_currency_datasource.dart` already wired; update labels + spoken labels | 1 day |
| Document limitations | Denominations, lighting, accuracy, conditions | 1 day |

### E. Voice assistant

| Task | Details | Effort |
|------|---------|--------|
| Add Hindi commands | Extend `_commandEntries` in `voice_command_service.dart` with Hindi phrases | 1 day |
| Commands | "What is in front of me?", "Read this text", "Identify this object", "Describe surroundings", "Read currency", "Repeat that", "Change language to Hindi/English" | 1 day |
| Offline speech notice | Detect if offline speech pack missing; inform user | 1 day |
| Language switch | TTS `setLanguage` + settings Hindi/English | 1 day |

**Exit criteria:** Real TFLite inference runs for obstacle + currency; OCR reads text; voice commands work; Hindi supported where device allows; limitations documented.

---

## Phase 4 â€” Accessibility and UX

| Task | Details | Effort |
|------|---------|--------|
| TalkBack testing | Real device; verify all Semantics labels/hints/liveRegion | 2 days |
| Large controls | Min 56â€“60 dp buttons; verify | 0.5 day |
| High contrast | Verify contrast ratios; high-contrast toggle | 1 day |
| Adjustable text | System font scaling test | 1 day |
| Voice-guided navigation | Home menu reads options; voice jumps to routes | Already present; verify |
| Audio feedback | TTS for all important actions; error announcements | Already present; verify |
| Hindi/English language | Settings language switch | 0.5 day |

**Exit criteria:** App usable with TalkBack on real device; all critical actions announced.

---

## Phase 5 â€” Python backend (optional)

| Task | Details | Effort |
|------|---------|--------|
| Preserve existing FastAPI | `nova_other_sections_backend_ml/backend/` unchanged except config | 0 day |
| Local dev setup | SQLite default; document `uvicorn app.main:app --reload` | 0.5 day |
| No hardcoded production URL | `API_BASE_URL` injected via `--dart-define`; placeholder not used in release | 0.5 day |
| Core features offline | Verify app works with backend unreachable | 1 day |
| Secrets | No hardcoded JWT/AES keys; use `.env` only | 0.5 day |

**Exit criteria:** Backend runs locally; app works without it.

---

## Phase 6 â€” Database and security

| Task | Details | Effort |
|------|---------|--------|
| Migrate to Drift/SQLite | Replace JSON `AppDatabase` with Drift schema + codegen | 3 days |
| Store only necessary prefs | Language, rate, contrast only | 0.5 day |
| No image storage unless consented | Camera images not persisted by default | 0.5 day |
| Remove hardcoded secrets | Backend `.env.example` placeholders not committed | 0.5 day |
| HTTPS for remote | `usesCleartextTraffic="false"`; backend HTTPSRedirectMiddleware in prod | 0.5 day |
| Permission explanations | Manifest + runtime rationale strings | 0.5 day |
| `SECURITY_AND_PRIVACY.md` | Document data handling | 1 day |

**Exit criteria:** Drift database working; no hardcoded secrets; security doc created.

---

## Phase 7 â€” Testing and QA

| Task | Command | Effort |
|------|---------|--------|
| Flutter doctor | `flutter doctor` | 0.5 day |
| Pub get | `flutter pub get` | 0.5 day |
| Analyze | `flutter analyze` | 0.5 day |
| Flutter tests | `flutter test` | 0.5 day |
| Backend tests | `python -m pytest` (if backend used) | 0.5 day |
| Functional tests | 18 scenarios (launch, camera, OCR, TTS, voice, Hindi, EN, currency, offline, no internet, backend down, DB, TalkBack, denial, low memory, low light) | 5â€“7 days |
| Real-device testing | Physical Android device | 3â€“5 days |
| Reports | `TEST_REPORT.md`, `KNOWN_LIMITATIONS.md`, `BUG_REPORT.md` | 1 day |

**Exit criteria:** All checks pass; tested vs unverified clearly distinguished.

---

## Phase 8 â€” Android build (release)

| Task | Command | Effort |
|------|---------|--------|
| Create keystore | Android keytool; store securely, never commit | 0.5 day |
| Signing config | `android/app/build.gradle.kts` release signingConfig | 0.5 day |
| Clean + get | `flutter clean && flutter pub get` | 0.5 day |
| Analyze + test | `flutter analyze && flutter test` | 0.5 day |
| Build APK | `flutter build apk --release` | 1 day |
| Build AAB | `flutter build appbundle --release` | 1 day |
| Verify outputs | `build/app/outputs/flutter-apk/app-release.apk`, `build/app/outputs/bundle/release/app-release.aab` | 0.5 day |

**Exit criteria:** Signed APK + AAB generated; no debug settings; no secrets.

---

## Phase 9 â€” Distribution (zero budget)

| Task | Details | Effort |
|------|---------|--------|
| GitHub Releases | Upload APK/AAB; release notes; free | 1 day |
| App description, screenshots, icon | Prepare assets | 1 day |
| Privacy policy | Write and publish | 0.5 day |
| Data Safety / content rating | Document for any store listing | 0.5 day |
| Play Store fee disclosure | $25 one-time if public listing required; document free alternative | 0.5 day |

**Exit criteria:** GitHub release available; user approves before publishing.

---

## Phase 10 â€” MCA documentation

| Document | Details |
|----------|---------|
| Abstract, problem statement, objectives | Plain language for viva |
| Existing vs proposed system | Comparison |
| System architecture | UML: use-case, DFD, class, sequence |
| Technology stack | Flutter, Dart, TFLite, ML Kit, FastAPI, SQLite |
| Module descriptions | All 6 modules |
| Implementation details | Code references |
| Testing report | From Phase 7 |
| Screenshots | From real device |
| Limitations | From `KNOWN_LIMITATIONS.md` |
| Future scope | Honest, no fabricated claims |
| Conclusion + references | Real references only |

---

## Dependencies between phases

- Phase 2 depends on Phase 1 approval
- Phase 3 depends on Phase 2 (branding) + model training time
- Phase 3-A needs `.tflite` model before real inference can be verified
- Phase 3-D needs Indian currency dataset before training
- Phase 6 depends on Phase 5 (DB decision)
- Phase 8 depends on Phases 2â€“7 complete
- Phase 9 depends on Phase 8 + user approval to publish

## Risks

| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| Flutter not installed | High | High | Install immediately; `flutter doctor` |
| No `.tflite` models | High | High | Train via free ml_pipeline; budget 1â€“2 weeks |
| Indian currency dataset unavailable | Medium | High | Self-collect; use open dataset; document if not possible |
| Offline Hindi TTS/OCR unavailable | Medium | Medium | Test on device; document limitation; English fallback |
| Real device unavailable | Medium | High | Use emulator where possible; note unverified items |
| Play Store fee required | N/A (optional) | Medium | Use GitHub Releases; disclose $25 if public Play needed |

## Estimated effort

| Phase | Effort |
|-------|--------|
| Phase 0 Environment | 2.5 days |
| Phase 1 Audit | Complete |
| Phase 2 Branding | 5.5 days |
| Phase 3 Core AI | 18â€“28 days |
| Phase 4 Accessibility | 5 days |
| Phase 5 Backend | 2.5 days |
| Phase 6 DB/Security | 5.5 days |
| Phase 7 Testing | 10â€“14 days |
| Phase 8 Build | 4 days |
| Phase 9 Distribution | 3.5 days |
| Phase 10 Docs | 5 days |

**Total: ~56â€“78 days** (approximately 8â€“11 weeks full-time; longer part-time). Dominated by model training (Phase 3) and real-device testing (Phase 7).

**No source code modified.** Awaiting your approval to proceed to Phase 2.

