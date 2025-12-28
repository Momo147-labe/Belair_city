import '../core/database/database_helper.dart';

class AuthService {
  final dbHelper = DatabaseHelper.instance;

  Future<Map<String, dynamic>?> login(String username, String password) async {
    final result = await dbHelper.query(
      'users',
      where: 'username=? AND password=?',
      whereArgs: [username, password],
    );
    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }

  Future<int> register(Map<String, dynamic> user) async {
    // Vérifier si le nom d'utilisateur existe déjà
    final exists = await dbHelper.usernameExists(user['username']);
    if (exists) {
      throw Exception('Ce nom d\'utilisateur existe déjà');
    }
    
    return await dbHelper.insert('users', user);
  }
}
