import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';
import '../models/conversation.dart';

class DatabaseService {
  // Save user data
  Future<void> saveUser(UserModel user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_${user.id}', jsonEncode(user.toJson()));
    } catch (e) {
      print('Error saving user: $e');
    }
  }
  
  // Get user data
  Future<UserModel?> getUser(String userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user_$userId');
      
      if (userJson == null) return null;
      
      return UserModel.fromJson(jsonDecode(userJson));
    } catch (e) {
      print('Error loading user: $e');
      return null;
    }
  }
  
  // Save conversation
  Future<void> saveConversation(Conversation conversation) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Get existing conversations
      final conversationsJson = prefs.getString('conversations_${conversation.userId}');
      List<dynamic> conversations = conversationsJson != null 
          ? jsonDecode(conversationsJson) 
          : [];
      
      // Add new conversation
      conversations.add(conversation.toJson());
      
      // Save back
      await prefs.setString(
        'conversations_${conversation.userId}',
        jsonEncode(conversations),
      );
    } catch (e) {
      print('Error saving conversation: $e');
    }
  }
  
  // Get user conversations
  Future<List<Conversation>> getConversations(String userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final conversationsJson = prefs.getString('conversations_$userId');
      
      if (conversationsJson == null) return [];
      
      List<dynamic> conversations = jsonDecode(conversationsJson);
      return conversations.map((c) => Conversation.fromJson(c)).toList();
    } catch (e) {
      print('Error loading conversations: $e');
      return [];
    }
  }
  
  // Clear old conversations (30 hours)
  Future<void> clearOldConversations(String userId) async {
    try {
      final conversations = await getConversations(userId);
      final cutoff = DateTime.now().subtract(Duration(hours: 30));
      
      final filtered = conversations
          .where((c) => c.timestamp.isAfter(cutoff))
          .toList();
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        'conversations_$userId',
        jsonEncode(filtered.map((c) => c.toJson()).toList()),
      );
    } catch (e) {
      print('Error clearing conversations: $e');
    }
  }
  
  // Save analytics
  Future<void> saveAnalytics(String userId, Map<String, dynamic> data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final timestamp = DateTime.now().toIso8601String();
      
      await prefs.setString(
        'analytics_${userId}_$timestamp',
        jsonEncode(data),
      );
    } catch (e) {
      print('Error saving analytics: $e');
    }
  }
}

final databaseService = DatabaseService();