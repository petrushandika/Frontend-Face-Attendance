import 'dart:async';
import 'package:face_attendance/services/auth.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._authService) {
    unawaited(_checkAuthStatus());
  }

  final AuthService _authService;
  bool _isAuthenticated = false;

  bool get isAuthenticated => _isAuthenticated;

  Future<void> _checkAuthStatus() async {
    final token = await _authService.getToken();
    _isAuthenticated = token != null;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    await _authService.saveTokens(
      token: 'mock_token',
      refreshToken: 'mock_refresh_token',
    );
    _isAuthenticated = true;
    notifyListeners();
  }

  Future<void> logout() async {
    await _authService.clearTokens();
    _isAuthenticated = false;
    notifyListeners();
  }
}
