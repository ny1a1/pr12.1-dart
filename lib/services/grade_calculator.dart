class GradeCalculator {
  double calculateAverage(List<int> grades) {
    if (grades.isEmpty) return 0;
    return grades.reduce((a, b) => a + b) / grades.length;
  }

  double calculateGPA(int score) {
    if (score >= 90) return 4.0;
    if (score >= 75) return 3.0;
    if (score >= 60) return 2.0;
    if (score >= 50) return 1.0;
    return 0.0;
  }

  String getLetterGrade(int score) {
    if (score >= 90) return 'A';
    if (score >= 75) return 'B';
    if (score >= 60) return 'C';
    if (score >= 50) return 'D';
    return 'F';
  }

  bool isPassingGrade(int score) => score >= 60;
}