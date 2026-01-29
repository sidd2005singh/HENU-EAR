class Conversation {
  final String id;
  final String userId;
  final String role; // 'user' or 'assistant'
  final String message;
  final DateTime timestamp;
  final String? deviceName; // Earbuds/neckband name if connected
  
  Conversation({
    required this.id,
    required this.userId,
    required this.role,
    required this.message,
    required this.timestamp,
    this.deviceName,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'role': role,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
      'deviceName': deviceName,
    };
  }
  
  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'],
      userId: json['userId'],
      role: json['role'],
      message: json['message'],
      timestamp: DateTime.parse(json['timestamp']),
      deviceName: json['deviceName'],
    );
  }
}

class ConversationHistory {
  final List<Conversation> _conversations = [];
  
  void add(Conversation conversation) {
    _conversations.add(conversation);
  }
  
  void addUserMessage(String userId, String message, {String? deviceName}) {
    _conversations.add(Conversation(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      role: 'user',
      message: message,
      timestamp: DateTime.now(),
      deviceName: deviceName,
    ));
  }
  
  void addAssistantMessage(String userId, String message, {String? deviceName}) {
    _conversations.add(Conversation(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      role: 'assistant',
      message: message,
      timestamp: DateTime.now(),
      deviceName: deviceName,
    ));
  }
  
  List<Conversation> get all => List.unmodifiable(_conversations);
  
  List<Map<String, String>> toApiFormat() {
    return _conversations.map((c) => {
      'role': c.role,
      'content': c.message,
    }).toList();
  }
  
  void clear() {
    _conversations.clear();
  }
  
  int get length => _conversations.length;
  bool get isEmpty => _conversations.isEmpty;
  bool get isNotEmpty => _conversations.isNotEmpty;
}