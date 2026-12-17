# Privacy Policy â€” NetraX

**Effective Date:** December 2026  
**App:** NetraX  
**Developer:** Bhuvan Dixit  
**Contact:** bhuvandixit1239@gmail.com

## 1. Introduction

NetraX ("we," "our," "us") is an offline-first Android vision and voice assistant designed to help visually impaired users understand their surroundings through camera-based object detection, text recognition (OCR), scene descriptions, Indian currency recognition, and voice interaction.

This Privacy Policy explains what information we collect, how we use it, and your choices. NetraX is built with privacy as a core principle: **the application works entirely offline for its core features and does not require you to create an account or provide personal information.**

## 2. Information We Collect

### 2.1 Information You Do Not Provide (Automatic / Local Only)

NetraX does **not** collect, transmit, or store any of the following on any server:

- Your name, email, phone number, or address
- Camera images or video frames (processed locally on your device only)
- Microphone audio recordings (processed locally for speech recognition only)
- Your location (GPS) â€” location permission is declared for emergency SMS functionality only and is not transmitted
- Device identifiers, IP address, or browsing history

### 2.2 Information Stored Locally (On Your Device Only)

The following data is stored **only on your Android device** in a local SQLite database and is **never uploaded**:

- App settings: language (Hindi/English), speech rate, high-contrast mode, camera preview toggle
- Usage events: which features you used (e.g., "obstacle detection started"), timestamps, and confidence scores (for your own reference)
- Feedback: whether you found a result helpful (positive/negative)
- Enrolled contacts (face recognition): names and facial embeddings, if you choose to enroll contacts

This data remains on your device unless you explicitly choose to sync it (see Section 4).

## 3. Permissions and Why We Need Them

| Permission | Purpose | Used For |
|------------|---------|----------|
| CAMERA | Capture video frames for object detection, OCR, currency, scene | On-device processing only |
| RECORD_AUDIO | Capture voice commands and TTS | Local speech recognition only |
| ACCESS_FINE_LOCATION / ACCESS_COARSE_LOCATION | Emergency SMS location sharing | Optional emergency feature only |
| INTERNET | Optional backend sync / GitHub release download | Only if you enable sync; core works offline |
| VIBRATE | Haptic feedback for alerts | Local only |
| SEND_SMS | Emergency "call for help" SMS | Only when you trigger emergency |
| FOREGROUND_SERVICE / WAKE_LOCK | Keep camera running during navigation | Local only |

You may deny any permission. Core features (object detection, OCR, currency, TTS) will work with camera and microphone. Denying location or SMS will disable emergency features only.

## 4. Optional Backend Sync

NetraX includes an **optional** Python FastAPI backend for non-critical features (scene description via cloud, model registry, usage-event sync). This backend is:

- **Not required** for core functionality
- **Self-hosted by you** if you choose to use it (no public server is provided by us)
- **Not connected to any account** â€” no registration or login is required

If you do not configure a backend URL, the app runs fully offline and no data leaves your device.

## 5. Children's Privacy

NetraX is designed for all users including children. We do not knowingly collect personal information from anyone. Because no personal information is collected or stored on servers, there is nothing to delete.

## 6. Data Security

- All processing happens on-device (camera frames, OCR text, TTS, TFLite model inference).
- No camera images or audio recordings are saved unless you explicitly consent.
- No secrets, API keys, or credentials are embedded in the app.
- Any remote communication (if you configure a backend) uses HTTPS only.

## 7. Your Choices

- **Disable sync:** Do not enter a backend URL; the app stays fully offline.
- **Deny permissions:** Deny location/SMS to disable emergency features.
- **Delete data:** Uninstalling the app removes all local data stored on your device.
- **Change language:** Switch between Hindi and English in Settings at any time.

## 8. Changes to This Policy

We may update this Privacy Policy. The current version is always available with the app release on GitHub.

## 9. Contact

If you have questions about this Privacy Policy, contact:

**Bhuvan Dixit**  
Email: bhuvandixit1239@gmail.com  
GitHub: https://github.com/bhuvan9149

---

*This app is a supplementary vision aid. It is not a replacement for a white cane, guide dog, or other established mobility assistance.*

