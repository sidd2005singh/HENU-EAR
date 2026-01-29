import 'package:porcupine_flutter/porcupine_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import '../utils/constants.dart';

class WakeWordService {
  PorcupineManager? _porcupineManager;
  bool _isListening = false;
  
  Function()? onWakeWordDetected;
  Function(String)? onError;
  
  String currentKeyword = 'jarvis'; // Temporary
  
  Future<bool> initialize() async {
    try {
      final status = await Permission.microphone.request();
      if (!status.isGranted) {
        onError?.call('Microphone permission required');
        return false;
      }
      
      _porcupineManager = await PorcupineManager.fromKeywords(
        AppConstants.porcupineAccessKey,
        [currentKeyword],
        (keywordIndex) {
          print('Wake word detected!');
          onWakeWordDetected?.call();
        },
        errorCallback: (error) {
          onError?.call(error.message ?? 'Wake word error');
        },
      );
      
      return true;
    } catch (e) {
      print('Wake word initialization error: $e');
      return false;
    }
  }
  
  Future<bool> startListening() async {
    if (_porcupineManager == null) {
      final initialized = await initialize();
      if (!initialized) return false;
    }
    
    try {
      await _porcupineManager?.start();
      _isListening = true;
      return true;
    } catch (e) {
      print('Start listening error: $e');
      return false;
    }
  }
  
  Future<void> stopListening() async {
    if (_porcupineManager != null && _isListening) {
      await _porcupineManager?.stop();
      _isListening = false;
    }
  }
  
  bool get isListening => _isListening;
  String get keyword => currentKeyword;
}

final wakeWordService = WakeWordService();