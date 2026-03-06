import 'package:flutter_test/flutter_test.dart';
import 'package:pr12_1/services/grade_calculator.dart';

void main() {
  final calc = GradeCalculator();

  group('GradeCalculator tests', () {
    test('calculateAverage with values', () {
      expect(calc.calculateAverage([100, 80, 60]), 80);
    });

    test('calculateAverage empty list', () {
      expect(calc.calculateAverage([]), 0);
    });

    test('calculateGPA exact values', () {
      expect(calc.calculateGPA(90), 4.0);
      expect(calc.calculateGPA(75), 3.0);
      expect(calc.calculateGPA(60), 2.0);
    });

    test('getLetterGrade', () {
      expect(calc.getLetterGrade(95), 'A');
      expect(calc.getLetterGrade(70), 'C');
    });

    test('isPassingGrade true/false', () {
      expect(calc.isPassingGrade(65), true);
      expect(calc.isPassingGrade(50), false);
    });
  });
}