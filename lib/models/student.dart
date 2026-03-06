class Student {
  final String id;
  final String name;
  final List<int> grades;

  Student({required this.id, required this.name, required this.grades});

  double get averageGrade =>
      grades.isEmpty ? 0 : grades.reduce((a, b) => a + b) / grades.length;

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'],
      grades: List<int>.from(json['grades']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'grades': grades,
  };

  Student copyWith({String? name, List<int>? grades}) {
    return Student(
      id: id,
      name: name ?? this.name,
      grades: grades ?? this.grades,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is Student && other.id == id && other.name == name;

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}