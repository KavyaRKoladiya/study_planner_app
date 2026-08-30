class Student {
  const Student({
    required this.id,
    required this.name,
    required this.email,
    required this.semester,
  });

  final String id;
  final String name;
  final String email;
  final int semester;

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] as String,
      name: json['name'] as String,
      email: (json['email'] as String?) ?? '',
      semester: (json['semester'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'semester': semester,
    };
  }

  Student copyWith({
    String? id,
    String? name,
    String? email,
    int? semester,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      semester: semester ?? this.semester,
    );
  }
}
