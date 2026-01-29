import 'package:flutter_tts/flutter_tts.dart';

class TTSService {
  final FlutterTts _tts = FlutterTts();
  bool _isInitialized = false;
  
  double _speechRate = 0.5;
  double _pitch = 1.1;
  double _volume = 1.0;
  String currentLanguage = 'en-IN';
  
  Function()? onStart;
  Function()? onComplete;
  Function(String)? onError;
  
  Future<bool> initialize() async {
    try {
      _tts.setStartHandler(() {
        onStart?.call();
      });
      
      _tts.setCompletionHandler(() {
        onComplete?.call();
      });
      
      _tts.setErrorHandler((msg) {
        onError?.call(msg);
      });
      
      await _tts.setLanguage(currentLanguage);
      await _tts.setSpeechRate(_speechRate);
      await _tts.setPitch(_pitch);
      await _tts.setVolume(_volume);
      
      _isInitialized = true;
      return true;
    } catch (e) {
      print('TTS initialization error: $e');
      return false;
    }
  }
  
  Future<void> speak(String text, {bool emotional = false}) async {
    if (!_isInitialized) {
      await initialize();
    }
    
    try {
      await _tts.stop();
      
      if (emotional) {
        await _tts.setSpeechRate(0.55);
        await _tts.setPitch(1.15);
      }
      
      await _tts.speak(text);
      
      if (emotional) {
        await _tts.setSpeechRate(_speechRate);
        await _tts.setPitch(_pitch);
      }
    } catch (e) {
      print('Speak error: $e');
    }
  }
  
  Future<void> stop() async {
    await _tts.stop();
  }
}

final ttsService = TTSService();