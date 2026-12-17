SYNOPSIS

PROJECT REPORT

ON

"NetraX - AN OFFLINE-FIRST AI VISION AND VOICE ASSISTANT FOR VISUALLY IMPAIRED PEOPLE"

Submitted in Partial Fulfillment of the Requirements
for the Degree of

MASTER OF COMPUTER APPLICATIONS
(Integrated)

by

[Name of Student]

(Enrollment No. xxxxxxxxx)
(Roll No. xxxxxxxxx)
(College Code 005)

Under the Guidance of

[Name of Guide]
[Designation]

Raja Balwant Singh Management Technical Campus, Agra

Faculty of P.G. Degree in Computer Application

RAJA BALWANT SINGH MANAGEMENT TECHNICAL CAMPUS, AGRA

Dr. A. P. J. ABDUL KALAM TECHNICAL UNIVERSITY (Formerly Uttar Pradesh Technical University) LUCKNOW

December, 2026

============================================================

1. TITLE OF THE PROJECT

NetraX - An Offline-First AI Vision and Voice Assistant for Visually Impaired People

2. STUDENT DETAILS

Name: Bhuvan Dixit
Enrollment No.: 2200050060023
Roll No.: 2200050060023 (same as enrollment)
College Code: 005
Course: Master of Computer Applications (Integrated)
Institution: Raja Balwant Singh Management Technical Campus, Agra
University: Dr. A. P. J. Abdul Kalam Technical University, Lucknow

3. GUIDE DETAILS

Name: [Name of Guide]
Designation: [Designation]
Department: Department of Computer Application
Institution: Raja Balwant Singh Management Technical Campus, Agra

**Guide Details:**
Name: Kuldeep Kumar
Designation: Assistant Professor
Department: Department of Computer Application
Institution: Raja Balwant Singh Management Technical Campus, Agra

4. INTRODUCTION

Visually impaired individuals face significant challenges in understanding their immediate surroundings, reading printed text, identifying currency, and navigating independently. Existing assistive solutions often depend on continuous internet connectivity, expensive cloud-based AI APIs, or proprietary hardware, making them unaffordable and unreliable in low-connectivity or zero-budget scenarios. There is a need for an accessible, offline-first, zero-cost Android application that provides real-time vision and voice assistance to visually impaired users without mandatory paid subscriptions.

5. PROBLEM STATEMENT

Visually impaired people require affordable, privacy-preserving, and offline-capable tools for object detection, text recognition (OCR), scene understanding, currency identification, and voice interaction. Commercial solutions rely on paid APIs and cloud servers, creating recurring costs and privacy concerns. This project addresses the gap by developing NetraX, an Android application built on Flutter with on-device TensorFlow Lite inference and Google ML Kit OCR, ensuring core functionality works without internet connectivity and without any mandatory paid service.

6. OBJECTIVES OF THE PROJECT

The primary objectives of NetraX are:

1. To develop an Android application that assists visually impaired users in understanding their surroundings through camera-based vision.
2. To implement on-device object detection using TensorFlow Lite without cloud dependency.
3. To implement offline text recognition (OCR) for English and Hindi using Google ML Kit.
4. To provide scene understanding and spoken descriptions of the user's environment.
5. To implement Indian currency recognition using a trained TensorFlow Lite model.
6. To enable voice-based interaction and commands with text-to-speech responses in Hindi and English.
7. To ensure accessibility through TalkBack support, large controls, high-contrast interface, and semantic labels.
8. To store user preferences locally using SQLite/Drift without collecting unnecessary personal information.
9. To deliver the application at zero development and distribution cost using GitHub Releases.
10. To document the project as per MCA final-year/mini-project requirements with verified, non-fabricated results.

7. SCOPE OF THE PROJECT

NetraX is an offline-first Android accessibility application targeted at visually impaired users. The scope includes:

- Object detection via camera using on-device TFLite models (83 common object classes).
- Text recognition (OCR) using the camera with text read aloud via Android TTS.
- Scene description of surroundings (on-device where feasible; backend-assisted otherwise).
- Indian currency denomination recognition.
- Voice commands in Hindi and English for hands-free operation.
- Text-to-speech output with adjustable speed and language.
- Accessibility-first UI with TalkBack compatibility, high contrast, and large touch targets.
- Local SQLite/Drift database for settings and usage events only.
- Optional Python FastAPI backend for non-critical features (scene description, model registry); core features work without it.
- Release APK/AAB generation and free distribution via GitHub Releases.

The application explicitly does NOT replace a white cane, guide dog, or other established mobility assistance. It is a supplementary vision aid.

8. METHODOLOGY

The project follows a phased development approach:

Phase 1 - Repository Audit: Inspect and understand the open-source the source repository repository (Flutter + FastAPI + ML pipeline); audit features, dependencies, licenses, and zero-budget feasibility.
Phase 2 - Branding: Rebrand the application as NetraX with new name, icon, splash screen, accessible theme, and improved home screen.
Phase 3 - Core AI Features: Bundle and verify TFLite models for object detection and Indian currency; implement OCR, scene understanding, and Hindi/English voice interaction.
Phase 4 - Accessibility and UX: Implement TalkBack support, semantic labels, high-contrast mode, adjustable text, and voice-guided navigation.
Phase 5 - Backend: Preserve the optional FastAPI backend; ensure core features work offline without it.
Phase 6 - Database and Security: Migrate to Drift/SQLite; store only necessary preferences; avoid hardcoded secrets.
Phase 7 - Testing: Flutter analyze/test, backend pytest, functional testing on real device, offline operation testing.
Phase 8 - Android Build: Signed release APK and AAB with proper signing keystore.
Phase 9 - Distribution: GitHub Releases distribution with privacy policy and release notes.
Phase 10 - Documentation: MCA project report, UML diagrams, testing report, limitations, future scope.

Development tools: Flutter SDK (Dart), Android Studio, Python (FastAPI backend, ML training), TensorFlow Lite, Google ML Kit, Git/GitHub.

9. SYSTEM REQUIREMENTS

Hardware Requirements:
- Android device with camera (rear-facing preferred), API level 24 (Android 7.0) or above.
- Minimum 2 GB RAM (recommended 4 GB).
- Microphone for voice input.
- Speaker/headphones for TTS output.
- Internet connection optional (required only for backend-dependent features and app distribution).

Software Requirements:
- Flutter 3.22+, Dart 3.4+
- Android SDK API 24+
- Python 3.10+ (for optional backend and ML training)
- TensorFlow Lite, google_mlkit_text_recognition, flutter_tts, speech_to_text
- SQLite/Drift for local database
- Git for version control

10. SYSTEM ANALYSIS

10.1 Identification of Need

Visually impaired users need real-time, affordable, and offline-capable assistance for daily tasks such as identifying objects, reading text, handling currency, and understanding scenes. Existing solutions are often expensive, cloud-dependent, or inaccessible.

10.2 Preliminary Investigation

An audit of the the source repository open-source repository revealed a Flutter-based accessibility app with object detection, OCR, scene description, currency detection (CFA francs), and face recognition modules. However, it lacks Indian currency support, Hindi language support, real committed TFLite models, and NetraX branding. Core features work in simulation mode only due to missing model files.

10.3 Feasibility Study

- Technical Feasibility: Flutter with TFLite and ML Kit supports on-device inference without internet. All selected dependencies are free and open-source.
- Economic Feasibility: Zero budget. No paid APIs, cloud servers, or subscriptions. Distribution via GitHub Releases is free.
- Operational Feasibility: The app runs entirely on the Android device; no dedicated infrastructure required for core features.

10.4 Data Flow Diagrams

0-Level DFD (Context Diagram):
[User] --> [NetraX App] --> [Camera / Microphone]
[NetraX App] --> [TFLite / ML Kit / TTS] --> [Spoken Output / Screen]
[NetraX App] --> [Local SQLite DB] --> [Settings / Preferences]
[NetraX App] --> [Optional FastAPI Backend] --> [Scene Description / Model Registry] (internet-dependent)

1-Level DFD:
Process 1: Camera Input -> Captures frames from rear camera.
Process 2: Object Detection -> Runs TFLite inference; detects objects; speaks names.
Process 3: OCR Text Recognition -> Extracts text via ML Kit; reads aloud.
Process 4: Currency Recognition -> Identifies Indian rupee denominations.
Process 5: Scene Understanding -> Provides spoken description of surroundings.
Process 6: Voice Commands -> Recognizes Hindi/English commands; routes to features.
Process 7: Text-to-Speech -> Converts responses to speech with priority handling.
Process 8: Local Database -> Stores settings and usage events locally.

10.5 Hardware Requirements

- Android smartphone/tablet with rear camera
- Minimum Android 7.0 (API 24)
- Microphone and speaker
- 2 GB+ RAM

10.6 Software Requirements

- Flutter 3.22+, Dart 3.4+
- Android Studio
- Python 3.10+ (backend/ML pipeline)
- TensorFlow Lite, Google ML Kit, flutter_tts, speech_to_text
- SQLite/Drift
- Git/GitHub

11. SYSTEM DESIGN

The application follows Clean Architecture with BLoC state management:

- Presentation Layer: Flutter UI screens (Home, Obstacle Detection, OCR, Scene, Currency, Settings) with TalkBack-compatible Semantics widgets.
- Domain Layer: Use cases (DetectObstacles, RecognizeText, ClassifyCurrency, DescribeScene) and repository interfaces.
- Data Layer: TFLite datasources, ML Kit OCR datasource, local database, optional HTTP client for backend.

Key design decisions:
- On-device inference for object detection, currency, and OCR to ensure offline operation.
- Optional backend for scene description and model updates; core features remain functional without it.
- Local JSON/SQLite storage for settings only; no personal images stored without consent.
- MIT-licensed codebase; redistributable models.

12. ER DIAGRAM / DATA STRUCTURES

Local entities (SQLite/Drift):
- UsageEvent (id, moduleId, timestamp, outcome, confidenceScore, synced)
- UserFeedback (id, eventServerId, isPositive, timestamp, synced)
- PendingSyncQueue (id, endpoint, payloadJson, createdAt, retryCount)
- Settings (language, speechRate, highContrast, debugCamera)
- EnrolledContact (id, name, embedding, createdAt) - optional face feature

13. SYSTEM IMPLEMENTATION

Implementation language: Dart (Flutter frontend), Python (optional backend).
Architecture: Clean Architecture + BLoC + GetIt dependency injection.
ML: TensorFlow Lite (on-device), Google ML Kit (OCR).
Database: SQLite via Drift (migrated from JSON file store).
Version control: Git and GitHub.

14. SYSTEM TESTING

Testing approach:
- Flutter unit and widget tests (flutter test)
- Flutter static analysis (flutter analyze)
- Backend tests using pytest
- Functional testing on real Android device covering: app launch, camera permission, OCR, object detection, TTS, voice commands, Hindi/English language, currency recognition, offline operation, internet disconnection, backend unavailability, database persistence, TalkBack compatibility, permission denial, low-light conditions.

Test reports will be maintained in TEST_REPORT.md, KNOWN_LIMITATIONS.md, and BUG_REPORT.md, clearly distinguishing tested from unverified features.

15. SYSTEM SECURITY MEASURES

- No hardcoded credentials or secrets; backend secrets in .env only.
- HTTPS for any remote communication (usesCleartextTraffic="false").
- Camera and microphone permissions requested at runtime with explanations.
- No camera images stored unless explicitly consented.
- Local storage of only necessary user preferences.
- Input validation for any backend API.
- MIT license with proper attribution preserved.

16. SYSTEM MODULES AND DESCRIPTIONS

1. Home Menu Module - Voice-navigable six-option menu with TalkBack labels.
2. Obstacle Detection Module - Real-time object detection with directional TTS alerts.
3. OCR Module - Camera-based text recognition read aloud.
4. Scene Description Module - Spoken description of surroundings (offline where possible).
5. Currency Detection Module - Indian rupee denomination identification.
6. Voice Assistant Module - Hindi/English voice commands and TTS responses.
7. Settings Module - Language, speech rate, contrast, and accessibility options.
8. Database Module - Local settings and usage-event persistence.
9. Backend Module (optional) - FastAPI server for scene description and model registry.

17. FUTURE SCOPE

- Integration of on-device vision-language model for richer scene descriptions.
- Support for additional Indian regional languages.
- Face recognition for identifying known contacts (privacy-preserving, local).
- Barcode/QR code reading for product identification.
- Crowdsourced, consent-based improvement of currency model with diverse lighting conditions.
- Distribution through additional free channels (subject to store policies).

18. LIMITATIONS

- Object detection limited to trained classes; does not detect every object.
- Currency recognition accuracy depends on trained Indian rupee dataset and lighting conditions.
- Hindi OCR (Devanagari) depends on Google ML Kit language script support.
- Offline TTS and speech recognition depend on device-installed language packs.
- Scene description may require internet/backend if no on-device VLM is feasible.
- Application is a supplementary aid, not a replacement for a white cane or guide dog.
- Zero-budget distribution via GitHub Releases; public Google Play Store listing requires a one-time $25 developer fee.

19. CONCLUSION

NetraX delivers an accessible, offline-first, zero-cost Android vision and voice assistant for visually impaired users. Built on the audited the source repository architecture, it provides object detection, OCR, scene understanding, Indian currency recognition, and Hindi/English voice interaction using entirely free and open-source technologies. Core features operate without internet, preserving privacy and reliability. The project is documented per MCA guidelines and ready for real-device testing, signed release builds, and free distribution via GitHub Releases.

20. REFERENCES

1. the source repository (BertinAm) - GitHub repository: https://github.com/BertinAm/the source repository (MIT License)
2. Flutter official documentation: https://docs.flutter.dev
3. TensorFlow Lite documentation: https://www.tensorflow.org/lite
4. Google ML Kit Text Recognition: https://developers.google.com/ml-kit
5. FastAPI documentation: https://fastapi.tiangolo.com
6. Drift database documentation: https://drift.databass.dev
7. Android Developer documentation: https://developer.android.com
8. MCA(Integrated) Mini Project Report Guidelines 2026, RBS Management Technical Campus, Agra / Dr. A.P.J. Abdul Kalam Technical University, Lucknow

============================================================
END OF SYNOPSIS

