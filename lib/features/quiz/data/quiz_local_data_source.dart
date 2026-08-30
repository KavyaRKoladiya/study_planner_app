import '../../../../core/database/app_database.dart';
import '../domain/models/quiz_models.dart';

class QuizLocalDataSource {
  QuizLocalDataSource(this._database);

  final AppDatabase _database;

  Future<void> saveResult(QuizResult result) async {
    final db = await _database.database;
    await db.insert('quiz_results', {
      'subject': result.subject,
      'chapter': result.chapter,
      'score': result.score,
      'total': result.total,
      'taken_at': result.takenAt.toIso8601String(),
    });
  }

  Future<List<QuizResult>> loadResults() async {
    final db = await _database.database;
    final rows = await db.query('quiz_results', orderBy: 'taken_at DESC');
    return [
      for (final row in rows)
        QuizResult(
          subject: row['subject'] as String,
          chapter: row['chapter'] as String,
          score: row['score'] as int,
          total: row['total'] as int,
          takenAt: DateTime.parse(row['taken_at'] as String),
        ),
    ];
  }

  List<QuizQuestion> questionsFor({
    required String subject,
    required String chapter,
  }) {
    return const [
      QuizQuestion(
        prompt: 'Sample question — replace with chapter content.',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        correctIndex: 0,
      ),
    ];
  }
}
