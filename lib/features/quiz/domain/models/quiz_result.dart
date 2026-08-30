class QuizResult {
  const QuizResult({
    required this.subjectId,
    required this.score,
    required this.maxScore,
    required this.timestamp,
  });

  final String subjectId;
  final int score;
  final int maxScore;
  final DateTime timestamp;

  double get percent => maxScore == 0 ? 0 : score / maxScore;

  factory QuizResult.fromJson(Map<String, dynamic> json) {
    return QuizResult(
      subjectId: json['subjectId'] as String,
      score: (json['score'] as num).toInt(),
      maxScore: (json['maxScore'] as num).toInt(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subjectId': subjectId,
      'score': score,
      'maxScore': maxScore,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
