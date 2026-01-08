import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';

class VoiceService {
  final stt.SpeechToText _speechToText = stt.SpeechToText();

  bool _isListening = false;
  bool _isInitialized = false;

  bool get isListening => _isListening;
  bool get isAvailable => _isInitialized && _speechToText.isAvailable;

  // ================= PERMISSION MICRO =================
  Future<bool> _requestMicPermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  // ================= INITIALISATION =================
  Future<bool> initialize() async {
    try {
      final hasPermission = await _requestMicPermission();
      if (!hasPermission) {
        print("❌ Permission micro refusée");
        return false;
      }

      _isInitialized = await _speechToText.initialize(
        onError: (error) => print('❌ Erreur STT: $error'),
        onStatus: (status) => print('🎤 Status STT: $status'),
      );

      return _isInitialized;
    } catch (e) {
      print('❌ Erreur initialisation vocale: $e');
      return false;
    }
  }

  // ================= START LISTENING =================
  Future<void> startListening({
    required Function(String) onResult,
    Function(String)? onPartialResult,
  }) async {
    if (!_isInitialized) {
      final ok = await initialize();
      if (!ok) return;
    }

    if (_speechToText.isAvailable && !_isListening) {
      _isListening = true;

      await _speechToText.listen(
        localeId: 'fr_FR',
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 3),
        partialResults: true,
        cancelOnError: true,
        onResult: (result) {
          if (result.finalResult) {
            onResult(result.recognizedWords);
            _isListening = false;
          } else if (onPartialResult != null) {
            onPartialResult(result.recognizedWords);
          }
        },
      );
    }
  }

  // ================= STOP LISTENING =================
  Future<void> stopListening() async {
    if (_isListening) {
      await _speechToText.stop();
      _isListening = false;
    }
  }

  // ================= DISPOSE =================
  void dispose() {
    _speechToText.stop();
  }
}
