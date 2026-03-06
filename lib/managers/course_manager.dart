import '../models/student.dart';

abstract class StudentRepository {
  Student? getStudentById(String id);
  List<Student> getAllStudents();
}

class CourseManager {
  final StudentRepository repository;

  CourseManager(this.repository);

  void addGrade(String studentId, int grade) {
    final student = repository.getStudentById(studentId);
    if (student != null) {
      student.grades.add(grade);
    }
  }

  Map<String, dynamic> getStudentReport(String studentId) {
    final student = repository.getStudentById(studentId);
    if (student == null) return {};
    return {
      'id': student.id,
      'name': student.name,
      'average': student.averageGrade,
    };
  }

  List<Student> getTopStudents(int n) {
    final students = repository.getAllStudents();
    students.sort((a, b) => b.averageGrade.compareTo(a.averageGrade));
    return students.take(n).toList();
  }
}