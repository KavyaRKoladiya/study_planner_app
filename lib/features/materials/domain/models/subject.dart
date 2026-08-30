class Subject {
  const Subject({
    required this.code,
    required this.name,
    required this.semester,
    this.chapters = const [],
  });

  final String code;
  final String name;
  final int semester;
  final List<String> chapters;
}
