import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';

class SpeechService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isInitialized = false;
  
  String currentLanguage = 'en_IN';
  
  Function(String)? onResult;
  Function(String)? onPartialResult;
  Function(String)? onError;
  Function()? onListening;
  Function()? onDone;
  
  Future<bool> initialize() async {
    try {
      final status = await Permission.microphone.request();
      if (!status.isGranted) {
        print('Microphone permission denied');
        return false;
      }
      
      _isInitialized = await _speech.initialize(
        onError: (error) {
          print('Speech error: ${error.errorMsg}');
          onError?.call(error.errorMsg);
        },
        onStatus: (status) {
          print('Speech status: $status');
          if (status == 'listening') {
            onListening?.call();
          } else if (status == 'done' || status == 'notListening') {
            onDone?.call();
          }
        },
      );
      
      return _isInitialized;
    } catch (e) {
      print('Speech initialization error: $e');
      return false;
    }
  }
  
  Future<void> startListening({
    Duration? listenFor,
    Duration? pauseFor,
  }) async {
    if (!_isInitialized) {
      final initialized = await initialize();
      if (!initialized) {
        onError?.call('Speech recognition not available');
        return;
      }
    }
    
    try {
      await _speech.listen(
        onResult: (result) {
          if (result.finalResult) {
            onResult?.call(result.recognizedWords);
          } else {
            onPartialResult?.call(result.recognizedWords);
          }
        },
        listenFor: listenFor ?? Duration(seconds: 30),
        pauseFor: pauseFor ?? Duration(seconds: 3),
        localeId: currentLanguage,
        partialResults: true,
        cancelOnError: false,
        listenMode: stt.ListenMode.confirmation,
      );
    } catch (e) {
      print('Start listening error: $e');
      onError?.call('Failed to start listening');
    }
  }
  
  Future<void> stopListening() async {
    if (_speech.isListening) {
      await _speech.stop();
    }
  }
  
  bool get isListening => _speech.isListening;
  bool get isAvailable => _isInitialized && _speech.isAvailable;
  
  void setLanguage(String languageName) {
    final languageCodes = {
      'English': 'en_IN',
      'Hindi': 'hi_IN',
    };
    
    if (languageCodes.containsKey(languageName)) {
      currentLanguage = languageCodes[languageName]!;
    }
  }
}

final speechService = SpeechService();