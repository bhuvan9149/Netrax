import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/ocr_result.dart';

class MlKitOcrDatasource {
  TextRecognitionScript _script = TextRecognitionScript.latin;
  TextRecognizer? _recognizer;

  MlKitOcrDatasource({TextRecognitionScript? script}) {
    _script = script ?? TextRecognitionScript.latin;
    _recognizer = TextRecognizer(script: _script);
  }

  /// Switch the recognition script (e.g. latin for English, devanagari for Hindi).
  Future<void> setScript(TextRecognitionScript script) async {
    if (_script == script) return;
    _script = script;
    await _recognizer?.close();
    _recognizer = TextRecognizer(script: _script);
  }

  Future<OcrResult> recognizeFromImage(File? imageFile) async {
    if (AppConstants.simulated || imageFile == null) {
      return const OcrResult(
        text: 'Welcome to NetraX. This is simulated OCR text for testing the read text feature.',
        language: 'en',
        success: true,
        blockCount: 1,
      );
    }

    if (_recognizer == null) {
      return const OcrResult(text: '', language: 'unknown', success: false);
    }

    try {
      final inputImage = InputImage.fromFilePath(imageFile.path);
      final recognised = await _recognizer!.processImage(inputImage);
      if (recognised.text.trim().isEmpty) {
        return const OcrResult(text: '', language: 'unknown', success: false);
      }
      final language = _script == TextRecognitionScript.devanagari ? 'hi' : 'en';
      return OcrResult(
        text: recognised.text,
        language: language,
        success: true,
        blockCount: recognised.blocks.length,
      );
    } catch (e) {
      debugPrint('ML Kit OCR failed: $e');
      return const OcrResult(text: '', language: 'unknown', success: false);
    }
  }

  Future<void> dispose() => _recognizer?.close();
}

