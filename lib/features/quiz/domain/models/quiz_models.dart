class QuizQuestion {
  const QuizQuestion({
    required this.prompt,
    required this.options,
    required this.correctIndex,
  });

  final String prompt;
  final List<String> options;
  final int correctIndex;
}

class QuizResult {
  const QuizResult({
    required this.subject,
    required this.chapter,
    required this.score,
    required this.total,
    required this.takenAt,
  });

  final String subject;
  final String chapter;
  final int score;
  final int total;
  final DateTime takenAt;

  double get percent => total == 0 ? 0 : score / total;
}
