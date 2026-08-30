class StudySession {
  const StudySession({
    required this.subjectId,
    required this.durationInMinutes,
    required this.date,
  });

  final String subjectId;
  final int durationInMinutes;
  final DateTime date;

  factory StudySession.fromJson(Map<String, dynamic> json) {
    return StudySession(
      subjectId: json['subjectId'] as String,
      durationInMinutes: (json['durationInMinutes'] as num).toInt(),
      date: DateTime.parse(json['date'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subjectId': subjectId,
      'durationInMinutes': durationInMinutes,
      'date': date.toIso8601String(),
    };
  }
}
