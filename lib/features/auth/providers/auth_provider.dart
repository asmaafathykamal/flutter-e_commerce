import 'package:flutter/material.dart';

import '../services/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;

  String? _error;

  bool get isLoading => _isLoading;

  String? get error => _error;

  bool get isLoggedIn => _authService.currentUser != null;

  Future<bool> login(String email, String password) async {
    try {
      _isLoading = true;

      _error = null;

      notifyListeners();

      await _authService.login(email: email, password: password);

      return true;
    } catch (e) {
      _error = e.toString();

      return false;
    } finally {
      _isLoading = false;

      notifyListeners();
    }
  }

  Future<bool> register(String name, String email, String password) async {
    try {
      _isLoading = true;

      _error = null;

      notifyListeners();

      await _authService.register(name: name, email: email, password: password);

      return true;
    } catch (e) {
      _error = e.toString();

      return false;
    } finally {
      _isLoading = false;

      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.logout();

    notifyListeners();
  }
}
