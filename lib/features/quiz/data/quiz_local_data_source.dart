import '../../../../core/database/app_database.dart';
import '../domain/models/quiz_question.dart';
import '../domain/models/quiz_result.dart';

class QuizLocalDataSource {
  QuizLocalDataSource(this._database);

  final AppDatabase _database;

  Future<void> saveResult(QuizResult result) async {
    final db = await _database.database;
    await db.insert('quiz_results', {
      'subject_id': result.subjectId,
      'score': result.score,
      'max_score': result.maxScore,
      'timestamp': result.timestamp.toIso8601String(),
    });
  }

  Future<List<QuizResult>> loadResults() async {
    final db = await _database.database;
    final rows = await db.query('quiz_results', orderBy: 'timestamp DESC');
    return [for (final row in rows) QuizResult.fromJson(_fromRow(row))];
  }

  List<QuizQuestion> questionsFor(String subjectId) {
    return const [
      QuizQuestion(
        question: 'Sample question — replace with chapter content.',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        correctIndex: 0,
      ),
    ];
  }

  Map<String, dynamic> _fromRow(Map<String, Object?> row) {
    return {
      'subjectId': row['subject_id'],
      'score': row['score'],
      'maxScore': row['max_score'],
      'timestamp': row['timestamp'],
    };
  }
}
