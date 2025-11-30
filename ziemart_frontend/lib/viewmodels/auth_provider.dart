import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  User? get user => _user;

  bool get isLoggedIn => _user != null;

  void setUser(Map<String, dynamic> userData) {
    _user = User.fromJson(userData);
    notifyListeners();
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
