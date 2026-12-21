import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  TtsService._();
  static final TtsService instance = TtsService._();

  final FlutterTts _tts = FlutterTts();
  bool _ready = false;

  Future<void> _ensureInit() async {
    if (_ready) return;
    try {
      await _tts.setVolume(1.0);
      await _tts.setPitch(1.0);
      await _tts.setSpeechRate(0.45);
      _ready = true;
    } catch (_) {
      _ready = false;
    }
  }

  Future<void> speak(
    BuildContext context,
    String text, {
    required String locale,
    double rate = 0.45,
  }) async {
    if (text.trim().isEmpty) return;
    try {
      await _ensureInit();
      await _tts.stop();
      await _tts.setLanguage(locale);
      await _tts.setSpeechRate(rate);
      final result = await _tts.speak(text);
      if (result != 1 && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              locale == 'ja-JP'
                  ? 'تعذّر تشغيل النطق الياباني. تأكد من تثبيت حزمة اللغة اليابانية في إعدادات النطق بالهاتف.'
                  : 'تعذّر تشغيل النطق. تأكد من تفعيل محرك Text-to-Speech على هاتفك.',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('ميزة النطق غير متاحة على هذا الجهاز حاليًا.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }
}
