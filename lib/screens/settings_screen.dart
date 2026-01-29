import 'package:flutter/material.dart';
import '../services/speech_service.dart';
import '../services/tts_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _language = 'English';
  double _speechRate = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          ListTile(
            title: Text('Language'),
            subtitle: Text(_language),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          ListTile(
            title: Text('Speech Speed'),
            subtitle: Slider(
              value: _speechRate,
              min: 0.3,
              max: 1.0,
              onChanged: (v) {
                setState(() => _speechRate = v);
                ttsService.setSpeechRate(v);
              },
            ),
          ),
          ListTile(
            title: Text('Test Voice'),
            trailing: Icon(Icons.volume_up),
            onTap: () => ttsService.speak('Hello, this is how I sound!'),
          ),
        ],
      ),
    );
  }
}