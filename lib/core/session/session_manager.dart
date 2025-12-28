import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static final SessionManager _instance = SessionManager._internal();
  factory SessionManager() => _instance;
  SessionManager._internal();

  static const _keyUserId = 'user_id';
  static const _keyUsername = 'username';
  static const _keyRole = 'role';
  static const _keyAcademicYearId = 'academic_year_id';
  static const _keyAcademicYearName = 'academic_year_name';

  int? userId;
  String? username;
  String? role;
  int? academicYearId;
  String? academicYearName;

  /// Charger session depuis SharedPreferences
  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getInt(_keyUserId);
    username = prefs.getString(_keyUsername);
    role = prefs.getString(_keyRole);
    academicYearId = prefs.getInt(_keyAcademicYearId);
    academicYearName = prefs.getString(_keyAcademicYearName);
  }

  /// Sauvegarder session
  Future<void> saveSession({
    required int userId,
    required String username,
    required String role,
    required int academicYearId,
    required String academicYearName,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    this.userId = userId;
    this.username = username;
    this.role = role;
    this.academicYearId = academicYearId;
    this.academicYearName = academicYearName;

    await prefs.setInt(_keyUserId, userId);
    await prefs.setString(_keyUsername, username);
    await prefs.setString(_keyRole, role);
    await prefs.setInt(_keyAcademicYearId, academicYearId);
    await prefs.setString(_keyAcademicYearName, academicYearName);
  }

  /// Détruire session (logout)
  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    userId = null;
    username = null;
    role = null;
    academicYearId = null;
    academicYearName = null;
    await prefs.clear();
  }

  /// Vérifier si utilisateur est connecté
  bool get isLoggedIn => userId != null && academicYearId != null;
}
