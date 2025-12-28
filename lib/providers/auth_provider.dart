import 'package:flutter/material.dart';
import '../core/session/session_manager.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final _authService = AuthService();
  final _session = SessionManager();

  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  Map<String, dynamic>? _user; // <-- stocker le user en mémoire
  Map<String, dynamic>? get user => _user; // <-- getter pour LoginPage

  Future<bool> login(String username, String password, int academicYearId, String academicYearName) async {
    final userData = await _authService.login(username, password);
    if (userData != null) {
      _user = userData; // <-- stocker ici
      await _session.saveSession(
        userId: userData['id'],
        username: userData['username'],
        role: userData['role'],
        academicYearId: academicYearId,
        academicYearName: academicYearName,
      );
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    await _session.clearSession();
    _isLoggedIn = false;
    _user = null; // <-- reset user
    notifyListeners();
  }
}
