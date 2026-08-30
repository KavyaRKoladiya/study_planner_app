class Student {
  const Student({
    required this.id,
    required this.name,
    required this.semester,
  });

  final String id;
  final String name;
  final int semester;

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] as String,
      name: json['name'] as String,
      semester: (json['semester'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'semester': semester,
    };
  }
}
