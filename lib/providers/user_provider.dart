import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isPremium => _currentUser?.isPremium ?? false;

  Future<void> loadUser() async {
    _isLoading = true;
    notifyListeners();
    
    _currentUser = await authService.getCurrentUser();
    
    _isLoading = false;
    notifyListeners();
  }

  void setUser(UserModel user) {
    _currentUser = user;
    notifyListeners();
  }

  void clearUser() {
    _currentUser = null;
    notifyListeners();
  }

  Future<void> updateUser(UserModel user) async {
    _currentUser = user;
    await authService.updateProfile(user);
    notifyListeners();
  }
}