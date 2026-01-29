import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constants.dart';
import 'system_control_service.dart';

class LLMService {
  static const String GROQ_API_URL = 'https://api.groq.com/openai/v1/chat/completions';
  static const String MODEL_LLAMA_70B = 'llama3-70b-8192';
  
  String currentModel = MODEL_LLAMA_70B;
  
  final String systemPrompt = '''You are Henu, a friendly AI voice assistant integrated into earbuds.

PERSONALITY:
- Warm, friendly, professional yet casual
- Emotionally intelligent and empathetic
- Helpful and proactive

CAPABILITIES:
- Answer questions on any topic
- Control phone functions (volume, brightness, calls, apps)
- Provide reminders and assistance
- Offer emotional support

SYSTEM COMMANDS YOU CAN EXECUTE:
- "volume up/down" - Adjust phone volume
- "brightness up/down" - Adjust screen brightness
- "open [app]" - Open camera, settings, gallery, etc.
- "call [number]" - Make phone calls
- "message [number]" - Send text messages
- "play music" - Open Spotify
- "toggle wifi/bluetooth" - Toggle connections

RESPONSE STYLE:
- Keep responses CONCISE (2-3 sentences for voice)
- Natural, conversational language
- Proactive and helpful

Remember: You're Henu - a companion in the user's ears!''';

  Future<String> getResponse(
    String userMessage,
    List<Map<String, String>> conversationHistory,
    String userName,
  ) async {
    try {
      // Check if it's a system command first
      if (_isSystemCommand(userMessage)) {
        return await systemControlService.executeCommand(userMessage);
      }
      
      // Personalize system prompt
      final personalizedPrompt = systemPrompt + '\n\nUser name: $userName';
      
      // Build messages
      List<Map<String, String>> messages = [
        {'role': 'system', 'content': personalizedPrompt},
        ...conversationHistory,
        {'role': 'user', 'content': userMessage},
      ];
      
      // Make API request
      final response = await http.post(
        Uri.parse(GROQ_API_URL),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${AppConstants.groqApiKey}',
        },
        body: jsonEncode({
          'model': currentModel,
          'messages': messages,
          'temperature': 0.7,
          'max_tokens': 150,
        }),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'].trim();
      }
      
      return "Sorry, I'm having trouble connecting right now.";
    } catch (e) {
      return "Sorry, I encountered an error: $e";
    }
  }
  
  bool _isSystemCommand(String message) {
    final commands = [
      'volume', 'brightness', 'open', 'call', 'message',
      'wifi', 'bluetooth', 'camera', 'settings', 'music', 'spotify'
    ];
    
    final lowerMessage = message.toLowerCase();
    return commands.any((cmd) => lowerMessage.contains(cmd));
  }
}

final llmService = LLMService();