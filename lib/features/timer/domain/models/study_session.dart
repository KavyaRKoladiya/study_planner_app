class StudySession {
  const StudySession({
    required this.subject,
    required this.durationSeconds,
    required this.startedAt,
  });

  final String subject;
  final int durationSeconds;
  final DateTime startedAt;
}
