import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/conversation.dart';
import '../services/wake_word_service.dart';
import '../services/speech_service.dart';
import '../services/llm_service.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import '../widgets/voice_indicator.dart';
import 'settings_screen.dart';
import 'chat_history_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final UserModel user;
  const HomeScreen({Key? key, required this.user}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isListening = false;
  bool _isProcessing = false;
  bool _isSpeaking = false;
  String _statusText = 'Initializing...';
  final ConversationHistory _history = ConversationHistory();

  @override
  void initState() {
    super.initState();
    _initializeServices();
  }

  Future<void> _initializeServices() async {
    await ttsService.initialize();
    await speechService.initialize();
    
    speechService.onResult = _handleSpeechResult;
    wakeWordService.onWakeWordDetected = _handleWakeWord;
    
    await wakeWordService.initialize();
    await wakeWordService.startListening();
    
    setState(() => _statusText = 'Say "Jarvis" to activate');
    
    await Future.delayed(Duration(seconds: 1));
    _speak('Hi ${widget.user.name.split(' ')[0]}! I\'m Henu. How can I help?');
  }

  void _handleWakeWord() {
    _speak('Yes?');
    Future.delayed(Duration(milliseconds: 800), _startListening);
  }

  Future<void> _startListening() async {
    setState(() {
      _isListening = true;
      _statusText = 'Listening...';
    });
    await speechService.startListening();
  }

  void _handleSpeechResult(String result) async {
    setState(() {
      _isListening = false;
      _isProcessing = true;
      _statusText = 'Thinking...';
    });

    _history.addUserMessage(widget.user.id, result, deviceName: widget.user.earbudsName);

    final response = await llmService.getResponse(
      result,
      _history.toApiFormat(),
      widget.user.name.split(' ')[0],
    );

    _history.addAssistantMessage(widget.user.id, response, deviceName: widget.user.earbudsName);

    setState(() {
      _isProcessing = false;
      _statusText = response;
    });

    await _speak(response);
  }

  Future<void> _speak(String text) async {
    setState(() => _isSpeaking = true);
    ttsService.onComplete = () {
      if (mounted) setState(() {
        _isSpeaking = false;
        _statusText = 'Say "Jarvis" to activate';
      });
    };
    await ttsService.speak(text, emotional: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  VoiceIndicator(
                    isListening: _isListening,
                    isProcessing: _isProcessing,
                    isSpeaking: _isSpeaking,
                    onTap: _startListening,
                  ),
                  SizedBox(height: 40),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Text(_statusText, textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(30),
              child: ElevatedButton(
                onPressed: _startListening,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.mic),
                    SizedBox(width: 12),
                    Text('Talk to Henu'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('HENU', style: TextStyle(fontSize: 36, color: AppTheme.sage, fontWeight: FontWeight.bold)),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.person),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(user: widget.user))),
              ),
              IconButton(
                icon: Icon(Icons.history),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ChatHistoryScreen(conversations: _history.all))),
              ),
              IconButton(
                icon: Icon(Icons.settings),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsScreen())),
              ),
            ],
          ),
        ],
      ),
    );
  }
}