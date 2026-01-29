import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:permission_handler/permission_handler.dart';

class SystemControlService {
  static const platform = MethodChannel('com.henu.ear/system');
  
  // Execute system command based on voice input
  Future<String> executeCommand(String command) async {
    command = command.toLowerCase();
    
    try {
      // Volume controls
      if (command.contains('volume up') || command.contains('increase volume')) {
        return await _adjustVolume(true);
      } else if (command.contains('volume down') || command.contains('decrease volume')) {
        return await _adjustVolume(false);
      }
      
      // Brightness
      else if (command.contains('brightness')) {
        if (command.contains('increase') || command.contains('up')) {
          return await _adjustBrightness(true);
        } else if (command.contains('decrease') || command.contains('down')) {
          return await _adjustBrightness(false);
        }
      }
      
      // WiFi/Bluetooth
      else if (command.contains('wifi')) {
        return await _toggleWifi();
      } else if (command.contains('bluetooth')) {
        return await _toggleBluetooth();
      }
      
      // Open apps
      else if (command.contains('open')) {
        return await _openApp(command);
      }
      
      // Make calls
      else if (command.contains('call')) {
        return await _makeCall(command);
      }
      
      // Send message
      else if (command.contains('message') || command.contains('text')) {
        return await _sendMessage(command);
      }
      
      // Play music
      else if (command.contains('play music') || command.contains('open spotify')) {
        return await _openSpotify();
      }
      
      // Take photo
      else if (command.contains('take photo') || command.contains('open camera')) {
        return await _openCamera();
      }
      
      return 'Command not recognized. Try saying "volume up", "open camera", etc.';
      
    } catch (e) {
      return 'Failed to execute command: $e';
    }
  }
  
  Future<String> _adjustVolume(bool increase) async {
    try {
      await platform.invokeMethod(increase ? 'volumeUp' : 'volumeDown');
      return increase ? 'Volume increased' : 'Volume decreased';
    } catch (e) {
      return 'Could not adjust volume';
    }
  }
  
  Future<String> _adjustBrightness(bool increase) async {
    try {
      await platform.invokeMethod('adjustBrightness', {'increase': increase});
      return increase ? 'Brightness increased' : 'Brightness decreased';
    } catch (e) {
      return 'Could not adjust brightness';
    }
  }
  
  Future<String> _toggleWifi() async {
    try {
      await platform.invokeMethod('toggleWifi');
      return 'WiFi toggled';
    } catch (e) {
      return 'Could not toggle WiFi. Please do it manually.';
    }
  }
  
  Future<String> _toggleBluetooth() async {
    try {
      await platform.invokeMethod('toggleBluetooth');
      return 'Bluetooth toggled';
    } catch (e) {
      return 'Could not toggle Bluetooth. Please do it manually.';
    }
  }
  
  Future<String> _openApp(String command) async {
    if (command.contains('camera')) {
      return await _openCamera();
    } else if (command.contains('settings')) {
      return await _openSettings();
    } else if (command.contains('gallery') || command.contains('photos')) {
      return await _openGallery();
    }
    return 'App not found';
  }
  
  Future<String> _openCamera() async {
    try {
      await platform.invokeMethod('openCamera');
      return 'Opening camera';
    } catch (e) {
      return 'Could not open camera';
    }
  }
  
  Future<String> _openSettings() async {
    try {
      await platform.invokeMethod('openSettings');
      return 'Opening settings';
    } catch (e) {
      return 'Could not open settings';
    }
  }
  
  Future<String> _openGallery() async {
    try {
      await platform.invokeMethod('openGallery');
      return 'Opening gallery';
    } catch (e) {
      return 'Could not open gallery';
    }
  }
  
  Future<String> _makeCall(String command) async {
    // Extract phone number from command
    final number = _extractPhoneNumber(command);
    
    if (number == null) {
      return 'Please specify a phone number';
    }
    
    try {
      final uri = Uri.parse('tel:$number');
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
        return 'Calling $number';
      }
      return 'Could not make call';
    } catch (e) {
      return 'Failed to make call';
    }
  }
  
  Future<String> _sendMessage(String command) async {
    final number = _extractPhoneNumber(command);
    
    if (number == null) {
      return 'Please specify a phone number';
    }
    
    try {
      final uri = Uri.parse('sms:$number');
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
        return 'Opening messages';
      }
      return 'Could not open messages';
    } catch (e) {
      return 'Failed to open messages';
    }
  }
  
  Future<String> _openSpotify() async {
    try {
      final uri = Uri.parse('spotify://');
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
        return 'Opening Spotify';
      }
      
      // Fallback to web
      final webUri = Uri.parse('https://open.spotify.com/');
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
      return 'Opening Spotify on web';
    } catch (e) {
      return 'Could not open Spotify';
    }
  }
  
  String? _extractPhoneNumber(String command) {
    // Simple regex to extract 10-digit number
    final regex = RegExp(r'\b\d{10}\b');
    final match = regex.firstMatch(command);
    return match?.group(0);
  }
}

final systemControlService = SystemControlService();