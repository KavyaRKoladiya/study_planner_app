class Subject {
  const Subject({
    required this.id,
    required this.semester,
    required this.name,
  });

  final String id;
  final int semester;
  final String name;

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'] as String,
      semester: (json['semester'] as num).toInt(),
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'semester': semester,
      'name': name,
    };
  }
}
