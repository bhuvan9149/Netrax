# Missing Components â€” NetraX

**Source:** `C:\engazewell-system\dr-ai\the source repository`  
**Purpose:** Identify every component missing, incomplete, broken, or cloud-dependent relative to the NetraX requirements.

---

## A. Branding (not present)

| # | Missing component | Current state | Required for NetraX |
|---|-------------------|---------------|-------------------------|
| B1 | Application name | "the original app / the original app Assistive Vision" / package `com.example.the Flutter app` | "NetraX" + unique package ID |
| B2 | App icon | Generic Flutter/the original app mipmap icons | NetraX icon (all densities + adaptive icon) |
| B3 | Splash screen | `launch_background.xml` (the original app themed) | NetraX branded splash |
| B4 | Color palette | the original app seed color `0xFF1A5276` | NetraX accessible palette |
| B5 | Typography | Standard Flutter text theme | Accessible, large, high-contrast typography |

---

## B. ML models (not committed / not real)

| # | Missing component | Current state | Required |
|---|-------------------|---------------|----------|
| M1 | Obstacle detection `.tflite` | `assets/models/` empty; real inference stubbed to simulation | Bundled TFLite model (83-class or subset) |
| M2 | Currency detection `.tflite` | Empty; CFA franc labels only | Indian rupee denomination TFLite model |
| M3 | Face detection `.tflite` (BlazeFace) | Empty | TFLite model |
| M4 | Face embedding `.tflite` (MobileFaceNet) | Empty | TFLite model |
| M5 | Indian currency label file | `cfa_labels.txt` = fcfa_500..10000 | `inr_labels.txt` with rupee denominations |
| M6 | Training datasets | `datasets/` not present in repo | Legally usable Indian currency + obstacle datasets |

**Critical:** The currency model is trained on CFA francs (Cameroon). It MUST NOT be relabelled as Indian rupees. A new Indian currency model must be trained from a legally usable dataset.

---

## C. Language support (incomplete)

| # | Missing component | Current state | Required |
|---|-------------------|---------------|----------|
| L1 | Hindi OCR (Devanagari) | ML Kit uses `TextRecognitionScript.latin` only | Verify ML Kit Devanagari support; else English-only with clear notice |
| L2 | Hindi TTS | Depends on device language pack; not verified | Test on device; announce if Hindi pack missing |
| L3 | Hindi voice commands | Router has English + French keywords only | Add Hindi command phrases |
| L4 | Hindi UI strings | All UI text in English | Hindi translations for core screens |

---

## D. Scene understanding (cloud-dependent / simulated)

| # | Missing component | Current state | Required |
|---|-------------------|---------------|----------|
| S1 | On-device scene description | Backend-dependent; backend `scene_service` is simulated only | Either integrate an on-device VLM or document network requirement clearly |
| S2 | Scene description offline fallback | Returns simulated text | Clear error message when offline; no crash |

---

## E. Database (implementation gap)

| # | Missing component | Current state | Required |
|---|-------------------|---------------|----------|
| D1 | Drift/SQLite actual implementation | `AppDatabase` uses JSON file; `drift` declared but unused | Migrate to Drift/SQLite with proper schema |
| D2 | Encrypted storage of sensitive data | `flutter_secure_storage` registered but minimally used | Use for any sensitive preferences |

---

## F. Accessibility (not verified)

| # | Missing component | Current state | Required |
|---|-------------------|---------------|----------|
| A1 | TalkBack real-device testing | Semantics widgets present but untested | Test with TalkBack on real device |
| A2 | Adjustable text size | TextTheme present; no system scaling test | Verify large-font behavior |
| A3 | High-contrast verification | Toggle exists; not verified | Verify contrast ratios |

---

## G. Backend (optional)

| # | Missing component | Current state | Required |
|---|-------------------|---------------|----------|
| G1 | Production backend URL | `https://the placeholder backend URL` is a placeholder that does not resolve | Keep backend optional; no hardcoded production URL |
| G2 | Deployment infrastructure | None (local Docker compose only) | Not required for zero-budget; document local dev setup |

---

## H. Build & release

| # | Missing component | Current state | Required |
|---|-------------------|---------------|----------|
| R1 | Release keystore | Release build uses debug signing config | Create and protect signing keystore |
| R2 | Signed APK/AAB | Not built | `flutter build apk --release` and `flutter build appbundle --release` |
| R3 | Version number | `1.0.0+1` | Bump for NetraX release |
| R4 | Privacy policy | None | Required for distribution |
| R5 | Release notes / screenshots | None | Required for GitHub Releases |

---

## I. Testing gaps

| # | Missing component | Current state | Required |
|---|-------------------|---------------|----------|
| T1 | Real-device tests | Widget + unit tests only; no device | Test on real Android device |
| T2 | Offline operation tests | Simulation mode masks behavior | Test with network disabled + real models |
| T3 | ML accuracy evaluation | No evaluation on real data | Evaluate object detection + currency models |
| T4 | Accessibility audit | Not performed | TalkBack + contrast testing |

---

## J. Not feasible within zero-budget (documented limitations)

| # | Component | Reason |
|---|-----------|--------|
| NF1 | Public Google Play Store listing | $25 USD one-time developer fee |
| NF2 | Paid cloud AI APIs | Prohibited by zero-budget rule |
| NF3 | Claimed accuracy without testing | Prohibited by engineering rules |
| NF4 | Offline Hindi OCR (if ML Kit lacks Devanagari) | Engine limitation |

---

## Summary of highest-priority missing items

1. Real `.tflite` models (obstacle + Indian currency) â€” blocks Phase 3
2. Indian currency training dataset â€” blocks currency feature
3. App branding (name, icon, splash) â€” blocks Phase 2
4. Drift/SQLite migration â€” blocks Phase 6
5. Release keystore + signed builds â€” blocks Phase 8

**No source code modified yet.** Awaiting approval before implementation.

