class UserModel {
  final String id;
  final String name;
  final String email;
  final String mobile;
  final String address;
  final String? earbudsName;
  final List<String> hobbies;
  final List<String> interests;
  final String? profileImage;
  final Map<String, String> socialLinks; // Instagram, Snapchat, WhatsApp, Spotify
  final bool isPremium;
  final DateTime? premiumExpiryDate;
  final DateTime createdAt;
  final DateTime lastActive;
  
  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    this.address = '',
    this.earbudsName,
    this.hobbies = const [],
    this.interests = const [],
    this.profileImage,
    this.socialLinks = const {},
    this.isPremium = false,
    this.premiumExpiryDate,
    DateTime? createdAt,
    DateTime? lastActive,
  })  : createdAt = createdAt ?? DateTime.now(),
        lastActive = lastActive ?? DateTime.now();
  
  // Generate unique user address (like username)
  String get uniqueAddress {
    return '${name.toLowerCase().replaceAll(' ', '_')}_${id.substring(0, 8)}';
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'mobile': mobile,
      'address': address,
      'earbudsName': earbudsName,
      'hobbies': hobbies,
      'interests': interests,
      'profileImage': profileImage,
      'socialLinks': socialLinks,
      'isPremium': isPremium,
      'premiumExpiryDate': premiumExpiryDate?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'lastActive': lastActive.toIso8601String(),
      'uniqueAddress': uniqueAddress,
    };
  }
  
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      mobile: json['mobile'],
      address: json['address'] ?? '',
      earbudsName: json['earbudsName'],
      hobbies: List<String>.from(json['hobbies'] ?? []),
      interests: List<String>.from(json['interests'] ?? []),
      profileImage: json['profileImage'],
      socialLinks: Map<String, String>.from(json['socialLinks'] ?? {}),
      isPremium: json['isPremium'] ?? false,
      premiumExpiryDate: json['premiumExpiryDate'] != null
          ? DateTime.parse(json['premiumExpiryDate'])
          : null,
      createdAt: DateTime.parse(json['createdAt']),
      lastActive: DateTime.parse(json['lastActive']),
    );
  }
  
  UserModel copyWith({
    String? name,
    String? email,
    String? mobile,
    String? address,
    String? earbudsName,
    List<String>? hobbies,
    List<String>? interests,
    String? profileImage,
    Map<String, String>? socialLinks,
    bool? isPremium,
    DateTime? premiumExpiryDate,
    DateTime? lastActive,
  }) {
    return UserModel(
      id: this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
      address: address ?? this.address,
      earbudsName: earbudsName ?? this.earbudsName,
      hobbies: hobbies ?? this.hobbies,
      interests: interests ?? this.interests,
      profileImage: profileImage ?? this.profileImage,
      socialLinks: socialLinks ?? this.socialLinks,
      isPremium: isPremium ?? this.isPremium,
      premiumExpiryDate: premiumExpiryDate ?? this.premiumExpiryDate,
      createdAt: this.createdAt,
      lastActive: lastActive ?? this.lastActive,
    );
  }
}