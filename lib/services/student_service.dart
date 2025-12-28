import '../core/database/database_helper.dart';

class StudentService {
  final dbHelper = DatabaseHelper.instance;

  Future<int> addStudent(Map<String, dynamic> student) async {
    return await dbHelper.insert('students', student);
  }

  Future<List<Map<String, dynamic>>> getStudents() async {
    return await dbHelper.query('students');
  }

  Future<int> updateStudent(int id, Map<String, dynamic> student) async {
    return await dbHelper.update('students', student, 'id=?', [id]);
  }

  Future<int> deleteStudent(int id) async {
    return await dbHelper.delete('students', 'id=?', [id]);
  }
}
