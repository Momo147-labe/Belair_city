import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'tables.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  factory DatabaseHelper() => instance;
  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'belair_city.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute(Tables.createUsers);
    await db.execute(Tables.createAcademicYears);
    await db.execute(Tables.createBlocks);
    await db.execute(Tables.createRooms);
    await db.execute(Tables.createStudents);
    await db.execute(Tables.createRoomOccupations);
    await db.execute(Tables.createRoomPrices);
    await db.execute(Tables.createRoomConditions);
    await db.execute(Tables.createMaintenanceTasks);
    await db.execute(Tables.createCityPresidents);
    await db.execute(Tables.createCityRules);
    await db.execute(Tables.createRuleViolations);
    
    // Insérer des utilisateurs de test
    await _insertTestData(db);
  }

  Future _insertTestData(Database db) async {
    // Utilisateurs de test
    await db.insert('users', {
      'username': 'admin',
      'password': 'admin123',
      'role': 'ADMIN'
    });
    await db.insert('users', {
      'username': 'manager',
      'password': 'manager123',
      'role': 'MANAGER'
    });
  }

  // CRUD générique
  Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert(table, data);
  }

  Future<int> update(String table, Map<String, dynamic> data, String where, List<dynamic> whereArgs) async {
    final db = await database;
    return await db.update(table, data, where: where, whereArgs: whereArgs);
  }

  Future<int> delete(String table, String where, List<dynamic> whereArgs) async {
    final db = await database;
    return await db.delete(table, where: where, whereArgs: whereArgs);
  }

  Future<List<Map<String, dynamic>>> query(String table, {String? where, List<dynamic>? whereArgs}) async {
    final db = await database;
    return await db.query(table, where: where, whereArgs: whereArgs);
  }

  /// Récupérer toutes les années académiques
  Future<List<Map<String, dynamic>>> getAcademicYears() async {
    final db = await database;
    final res = await db.query('academic_years', orderBy: 'id ASC');
    return res;
  }

  /// Insérer une nouvelle année académique
  Future<void> insertAcademicYear(String name, {bool setActive = true}) async {
    final db = await database;

    // Si setActive, désactive toutes les autres années
    if (setActive) {
      await db.update('academic_years', {'is_active': 0});
    }

    await db.insert('academic_years', {
      'name': name,
      'is_active': setActive ? 1 : 0,
    });
  }

  /// Récupérer l'année active
  Future<Map<String, dynamic>?> getActiveYear() async {
    final db = await database;
    final res = await db.query(
      'academic_years',
      where: 'is_active = ?',
      whereArgs: [1],
    );
    if (res.isNotEmpty) return res.first;
    return null;
  }

  /// Activer une année spécifique (désactive les autres)
  Future<void> activateYear(int id) async {
    final db = await database;
    await db.update('academic_years', {'is_active': 0});
    await db.update('academic_years', {'is_active': 1}, where: 'id = ?', whereArgs: [id]);
  }

  /// Supprimer et recréer la base de données (pour développement)
  Future<void> resetDatabase() async {
    String path = join(await getDatabasesPath(), 'belair_city.db');
    await deleteDatabase(path);
    _db = null;
    await database; // Recréer la base
  }

  /// Vérifier si un nom d'utilisateur existe
  Future<bool> usernameExists(String username) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: [username],
    );
    return result.isNotEmpty;
  }
}
