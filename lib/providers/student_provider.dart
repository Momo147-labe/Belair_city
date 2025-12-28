import 'package:flutter/material.dart';
import '../services/student_service.dart';

class StudentProvider extends ChangeNotifier {
  final _studentService = StudentService();
  List<Map<String, dynamic>> _students = [];
  List<Map<String, dynamic>> get students => _students;

  Future<void> loadStudents() async {
    _students = await _studentService.getStudents();
    notifyListeners();
  }

  Future<void> addStudent(Map<String, dynamic> student) async {
    await _studentService.addStudent(student);
    await loadStudents();
  }

  Future<void> updateStudent(int id, Map<String, dynamic> student) async {
    await _studentService.updateStudent(id, student);
    await loadStudents();
  }

  Future<void> deleteStudent(int id) async {
    await _studentService.deleteStudent(id);
    await loadStudents();
  }
}
