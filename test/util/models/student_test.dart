import 'package:flutter_test/flutter_test.dart';
import 'package:pr12_1/models/student.dart';

void main() {
  group('Student model tests', () {
    test('fromJson and toJson', () {
      final json = {'id': '1', 'name': 'Alice', 'grades': [90, 80]};
      final student = Student.fromJson(json);
      expect(student.toJson(), json);
    });

    test('averageGrade calculation', () {
      final student = Student(id: '1', name: 'Bob', grades: [100, 80]);
      expect(student.averageGrade, 90);
    });
  });
}