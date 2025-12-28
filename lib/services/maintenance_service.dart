import '../core/database/database_helper.dart';

class MaintenanceService {
  final dbHelper = DatabaseHelper.instance;

  Future<int> addTask(Map<String, dynamic> task) async {
    return await dbHelper.insert('maintenance_tasks', task);
  }

  Future<List<Map<String, dynamic>>> getTasksByYear(int yearId) async {
    return await dbHelper.query('maintenance_tasks', where: 'academic_year_id=?', whereArgs: [yearId]);
  }

  Future<int> updateTask(int id, Map<String, dynamic> task) async {
    return await dbHelper.update('maintenance_tasks', task, 'id=?', [id]);
  }

  Future<int> deleteTask(int id) async {
    return await dbHelper.delete('maintenance_tasks', 'id=?', [id]);
  }
}
