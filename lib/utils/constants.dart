class AppConstants {
  // App Info
  static const String appName = 'Henu Ear';
  static const String appVersion = '1.0.0';
  
  // Admin Credentials
  static const String adminUsername = 'henuear';
  static const String adminPassword = '123abc';
  
  // Demo User Credentials
  static const String demoUsername = 'sidd9352';
  static const String demoPassword = '123abc';
  
  // API Keys - REPLACE WITH YOUR KEYS
  static const String groqApiKey = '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  ';
  static const String porcupineAccessKey = 'cpcJAH3eN3JI90//cMAKJRYcWtWe/OsN214iaQGMhREAFtRZWfH8Xw==';
  static const String razorpayKey = 'YOUR_RAZORPAY_KEY';
  static const String razorpaySecret = 'YOUR_RAZORPAY_SECRET';
  
  // Payment
  static const double subscriptionPrice = 99.0; // INR
  static const String currency = 'INR';
  
  // Wake Word
  static const String wakeWord = 'hey henu';
  
  // Database Collections
  static const String usersCollection = 'users';
  static const String conversationsCollection = 'conversations';
  static const String analyticsCollection = 'analytics';
  
  // Subscription Plans
  static const Map<String, dynamic> freePlan = {
    'name': 'Free',
    'price': 0,
    'queries_per_day': 10,
  };
  
  static const Map<String, dynamic> premiumPlan = {
    'name': 'Premium',
    'price': 99,
    'queries_per_day': -1, // unlimited
  };
}

class AppColors {
  static const int sage = 0xFFA5AE79;
  static const int cream = 0xFFEEE9E9;
  static const int rose = 0xFFCE8596;
  static const int beige = 0xFFDEC0B2;
  static const int lavender = 0xFFBDC1D0;
}

class AppStrings {
  static const String loginTitle = 'Welcome to Henu';
  static const String loginSubtitle = 'Your AI companion in your ears';
  static const String paymentTitle = 'Choose Your Plan';
  static const String connectBluetooth = 'Connect Your Device';
  static const String sayHeyHenu = 'Say "Hey Henu" to activate';
}