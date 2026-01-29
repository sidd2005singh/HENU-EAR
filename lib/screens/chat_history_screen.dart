import 'package:flutter/material.dart';
import '../models/conversation.dart';
import '../theme/app_theme.dart';

class ChatHistoryScreen extends StatelessWidget {
  final List<Conversation> conversations;
  const ChatHistoryScreen({Key? key, required this.conversations}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chat History')),
      body: conversations.isEmpty
          ? Center(child: Text('No conversations yet'))
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: conversations.length,
              itemBuilder: (context, index) {
                final conv = conversations[index];
                final isUser = conv.role == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.only(bottom: 12),
                    padding: EdgeInsets.all(12),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                    decoration: BoxDecoration(
                      color: isUser ? AppTheme.rose : AppTheme.lavender.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(conv.message, style: TextStyle(color: isUser ? Colors.white : AppTheme.darkText)),
                  ),
                );
              },
            ),
    );
  }
}