import 'package:speech_to_text/speech_to_text.dart';

class VoiceRecorderService {
  final SpeechToText _stt = SpeechToText();
  bool _initialized = false;

  Future<bool> init() async {
    if (_initialized) return true;
    try {
      _initialized = await _stt.initialize();
    } catch (_) {
      _initialized = false;
    }
    return _initialized;
  }

  Future<void> startListening({
    required String localeId,
    required void Function(String text) onResult,
  }) async {
    final ok = await init();
    if (!ok) return;
    await _stt.listen(
      listenOptions: SpeechListenOptions(localeId: localeId),
      onResult: (res) => onResult(res.recognizedWords),
    );
  }

  Future<void> stop() async {
    if (_initialized && _stt.isListening) {
      await _stt.stop();
    }
  }
}
