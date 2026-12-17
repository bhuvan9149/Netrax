import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart';

class VoiceCommandRouter {
  final _controller = StreamController<VoiceCommand>.broadcast();

  Stream<VoiceCommand> get commands => _controller.stream;

  void dispatch(VoiceCommand command) => _controller.add(command);

  void dispose() => _controller.close();
}

class VoiceCommandService {
  final SpeechToText _speech;
  final VoiceCommandRouter _router;

  VoiceCommandService(this._router, {SpeechToText? speech})
      : _speech = speech ?? SpeechToText();

  /// Keyword → command. Checked in order; first match wins.
  ///
  /// Includes English and Hindi keywords. Hindi is provided both in
  /// Devanagari script and common romanized (Hinglish) forms, since device
  /// speech recognition may return either depending on the installed language
  /// pack. Offline speech input only works if the device has an offline Hindi
  /// pack installed; otherwise the recognizer falls back to online or English.
  static const List<MapEntry<String, VoiceCommand>> _commandEntries = [
    // ── Numbered options (most likely to be spoken) ──────────────────────
    MapEntry('option one',      VoiceCommand.option1),
    MapEntry('option 1',        VoiceCommand.option1),
    MapEntry('numéro un',       VoiceCommand.option1),
    MapEntry('option two',      VoiceCommand.option2),
    MapEntry('option 2',        VoiceCommand.option2),
    MapEntry('numéro deux',     VoiceCommand.option2),
    MapEntry('option three',    VoiceCommand.option3),
    MapEntry('option 3',        VoiceCommand.option3),
    MapEntry('numéro trois',    VoiceCommand.option3),
    MapEntry('option four',     VoiceCommand.option4),
    MapEntry('option 4',        VoiceCommand.option4),
    MapEntry('numéro quatre',   VoiceCommand.option4),
    MapEntry('option five',     VoiceCommand.option5),
    MapEntry('option 5',        VoiceCommand.option5),
    MapEntry('numéro cinq',     VoiceCommand.option5),
    MapEntry('option six',      VoiceCommand.option6),
    MapEntry('option 6',        VoiceCommand.option6),
    MapEntry('numéro six',      VoiceCommand.option6),
    // ── Stop / Control ───────────────────────────────────────────────────
    MapEntry('stop option',     VoiceCommand.stopCurrentOption),
    MapEntry('arrêter',         VoiceCommand.stopCurrentOption),
    MapEntry('stop',            VoiceCommand.stopTts),
    MapEntry('slow down',       VoiceCommand.slowTts),
    MapEntry('vitesse lente',   VoiceCommand.slowTts),
    MapEntry('speed up',        VoiceCommand.speedUpTts),
    MapEntry('vitesse rapide',  VoiceCommand.speedUpTts),
    // ── Emergency ────────────────────────────────────────────────────────
    MapEntry('call for help',   VoiceCommand.emergency),
    MapEntry('au secours',      VoiceCommand.emergency),
    MapEntry('help',            VoiceCommand.emergency),
    MapEntry('मदद',             VoiceCommand.emergency),
    MapEntry('madad',           VoiceCommand.emergency),
    // ── Module keywords (English + Hindi) ────────────────────────────────
    MapEntry('obstacle',        VoiceCommand.option1),
    MapEntry('read text',       VoiceCommand.option2),
    MapEntry('lire texte',      VoiceCommand.option2),
    MapEntry('describe scene',  VoiceCommand.option3),
    MapEntry('décrire',         VoiceCommand.option3),
    MapEntry('identify money',  VoiceCommand.option4),
    MapEntry('identifier argent', VoiceCommand.option4),
    MapEntry('who is this',     VoiceCommand.option5),
    MapEntry('qui est',         VoiceCommand.option5),
    MapEntry('settings',        VoiceCommand.option6),
    MapEntry('paramètres',      VoiceCommand.option6),
    // ── Hindi voice commands ─────────────────────────────────────────────
    MapEntry('सामने क्या है',      VoiceCommand.option1),
    MapEntry('samne kya hai',      VoiceCommand.option1),
    MapEntry('आगे क्या है',        VoiceCommand.option1),
    MapEntry('aage kya hai',       VoiceCommand.option1),
    MapEntry('यहां क्या है',        VoiceCommand.option1),
    MapEntry('yahan kya hai',      VoiceCommand.option1),
    MapEntry('टेक्स्ट पढ़ें',       VoiceCommand.option2),
    MapEntry('text padhen',        VoiceCommand.option2),
    MapEntry('पढ़ें',               VoiceCommand.option2),
    MapEntry('padhen',             VoiceCommand.option2),
    MapEntry('मुद्रा पहचानें',      VoiceCommand.option4),
    MapEntry('mudra pehchanein',   VoiceCommand.option4),
    MapEntry('नोट पहचानें',        VoiceCommand.option4),
    MapEntry('note pehchanein',    VoiceCommand.option4),
    MapEntry('दृश्य बताएं',        VoiceCommand.option3),
    MapEntry('drishya bataen',     VoiceCommand.option3),
    MapEntry('आसपास बताएं',       VoiceCommand.option3),
    MapEntry('aaspaas bataen',     VoiceCommand.option3),
    MapEntry('पहचानें',            VoiceCommand.option1),
    MapEntry('pehchanein',         VoiceCommand.option1),
    MapEntry('सेटिंग्ज',            VoiceCommand.option6),
    MapEntry('settings',           VoiceCommand.option6),
    MapEntry('भाषा हिंदी करें',    VoiceCommand.setLanguageHindi),
    MapEntry('bhasha hindi karen', VoiceCommand.setLanguageHindi),
    MapEntry('हिंदी करें',         VoiceCommand.setLanguageHindi),
    MapEntry('hindi karen',        VoiceCommand.setLanguageHindi),
    MapEntry('भाषा अंग्रेजी करें', VoiceCommand.setLanguageEnglish),
    MapEntry('bhasha angrezi karen', VoiceCommand.setLanguageEnglish),
    MapEntry('अंग्रेजी करें',      VoiceCommand.setLanguageEnglish),
    MapEntry('angrezi karen',      VoiceCommand.setLanguageEnglish),
    MapEntry('फिर से कहें',        VoiceCommand.repeatTts),
    MapEntry('phir se khein',      VoiceCommand.repeatTts),
    MapEntry('दुबारा बोलें',       VoiceCommand.repeatTts),
    MapEntry('dubara bolen',       VoiceCommand.repeatTts),
    MapEntry('repeat that',        VoiceCommand.repeatTts),
  ];

  Future<void> init(String locale) async {
    try {
      await _speech.initialize(
        onError: (err) => debugPrint('Speech error: $err'),
        debugLogging: false,
      );
    } catch (e) {
      debugPrint('Speech init failed: $e');
    }
  }

  /// Starts listening with the given locale. Pass 'hi_IN' for Hindi or
  /// 'en_IN'/'en_US' for English. Offline recognition only works if the
  /// device has the corresponding offline speech pack installed.
  void startListening({String localeId = 'en_IN'}) {
    try {
      _speech.listen(
        onResult: (result) {
          if (!result.finalResult) return;
          _processTranscript(result.recognizedWords.toLowerCase());
        },
        listenOptions: SpeechListenOptions(
          listenFor: const Duration(seconds: 30),
          pauseFor: const Duration(seconds: 3),
          partialResults: false,
          localeId: localeId,
        ),
      );
    } catch (e) {
      debugPrint('Speech listen failed: $e');
    }
  }

  void stopListening() => _speech.stop();

  @visibleForTesting
  void processTranscriptForTest(String transcript) =>
      _processTranscript(transcript.toLowerCase());

  void _processTranscript(String transcript) {
    for (final entry in _commandEntries) {
      if (transcript.contains(entry.key)) {
        _router.dispatch(entry.value);
        return;
      }
    }
  }
}

enum VoiceCommand {
  // Numbered menu options (1-indexed, matching on-screen numbers)
  option1,
  option2,
  option3,
  option4,
  option5,
  option6,
  // Control
  stopCurrentOption,
  slowTts,
  speedUpTts,
  stopTts,
  repeatTts,
  // Language switching
  setLanguageHindi,
  setLanguageEnglish,
  // Emergency
  emergency,
}
