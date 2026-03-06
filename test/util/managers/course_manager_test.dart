import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import '../../mocks.mocks.dart';
import 'package:pr12_1/models/student.dart';
import 'package:pr12_1/managers/course_manager.dart';

void main() {
  group('CourseManager getTopStudents tests', () {
    late MockStudentRepository repo;
    late CourseManager manager;

    setUp(() {
      repo = MockStudentRepository();
      manager = CourseManager(repo);
    });

    test('addGrade calls repository', () {
      final student = Student(id: '1', name: 'Alice', grades: []);
      when(repo.getStudentById('1')).thenReturn(student);

      manager.addGrade('1', 90);

      expect(student.grades, contains(90));
      verify(repo.getStudentById('1')).called(1);
    });

    test('getStudentReport returns correct data', () {
      final student = Student(id: '1', name: 'Alice', grades: [100, 80]);
      when(repo.getStudentById('1')).thenReturn(student);

      final report = manager.getStudentReport('1');

      expect(report['average'], 90);
      verify(repo.getStudentById('1')).called(1);
    });

    test('returns top N students by average grade', () {
      final s1 = Student(id: '1', name: 'Alice', grades: [100, 90]);
      final s2 = Student(id: '2', name: 'Bob', grades: [70, 80]);
      final s3 = Student(id: '3', name: 'Charlie', grades: [60, 50]);

      when(repo.getAllStudents()).thenReturn([s1, s2, s3]);

      final top2 = manager.getTopStudents(2);

      expect(top2.length, 2);
      expect(top2.first.name, 'Alice');
      expect(top2[1].name, 'Bob');
    });

    test('getTopStudents with n larger than list size', () {
      final s1 = Student(id: '1', name: 'Alice', grades: [100]);
      final s2 = Student(id: '2', name: 'Bob', grades: [80]);

      when(repo.getAllStudents()).thenReturn([s1, s2]);

      final top5 = manager.getTopStudents(5);

      expect(top5.length, 2);
    });
  });
}