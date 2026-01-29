import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../utils/constants.dart';
import 'package:uuid/uuid.dart';

class AuthService {
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _currentUserKey = 'current_user';
  
  // Demo login
  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      // Check demo credentials
      if (username == AppConstants.demoUsername && 
          password == AppConstants.demoPassword) {
        
        // Create demo user
        final user = UserModel(
          id: const Uuid().v4(),
          name: 'Siddharth Singh',
          email: 'sidd9352@henuear.com',
          mobile: '8094100513',
          address: 'Pali, Rajasthan, India',
          isPremium: true, // Free for demo user
          hobbies: ['Technology', 'Music'],
          interests: ['AI', 'Voice Assistants'],
        );
        
        // Save login state
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_isLoggedInKey, true);
        await prefs.setString(_currentUserKey, user.id);
        
        // Save user data (in real app, save to Firebase)
        await _saveUserLocally(user);
        
        return {
          'success': true,
          'user': user,
          'message': 'Welcome back, ${user.name}!',
        };
      }
      
      return {
        'success': false,
        'message': 'Invalid username or password',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Login failed: $e',
      };
    }
  }
  
  // Register new user
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
  }) async {
    try {
      final user = UserModel(
        id: const Uuid().v4(),
        name: name,
        email: email,
        mobile: mobile,
        isPremium: false, // Requires payment
      );
      
      await _saveUserLocally(user);
      
      return {
        'success': true,
        'user': user,
        'message': 'Registration successful!',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Registration failed: $e',
      };
    }
  }
  
  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }
  
  // Get current user
  Future<UserModel?> getCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString(_currentUserKey);
      
      if (userId == null) return null;
      
      // Load from local storage (in real app, load from Firebase)
      final userJson = prefs.getString('user_$userId');
      if (userJson == null) return null;
      
      return UserModel.fromJson(
        Map<String, dynamic>.from(
          // Parse JSON string
          {} // Simplified for demo
        ),
      );
    } catch (e) {
      return null;
    }
  }
  
  // Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isLoggedInKey);
    await prefs.remove(_currentUserKey);
  }
  
  // Check premium status
  Future<bool> isPremiumUser() async {
    final user = await getCurrentUser();
    if (user == null) return false;
    
    if (!user.isPremium) return false;
    
    // Check expiry
    if (user.premiumExpiryDate != null) {
      return user.premiumExpiryDate!.isAfter(DateTime.now());
    }
    
    return true;
  }
  
  // Save user locally
  Future<void> _saveUserLocally(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    // In real app, save to Firebase
    await prefs.setString('user_${user.id}', user.id);
  }
  
  // Update user profile
  Future<bool> updateProfile(UserModel user) async {
    try {
      await _saveUserLocally(user);
      return true;
    } catch (e) {
      return false;
    }
  }
}

final authService = AuthService();