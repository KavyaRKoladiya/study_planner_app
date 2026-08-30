import '../../../../core/database/app_database.dart';
import '../domain/models/study_session.dart';

class TimerLocalDataSource {
  TimerLocalDataSource(this._database);

  final AppDatabase _database;

  Future<void> saveSession(StudySession session) async {
    final db = await _database.database;
    await db.insert('study_sessions', {
      'subject': session.subject,
      'duration_seconds': session.durationSeconds,
      'started_at': session.startedAt.toIso8601String(),
    });
  }

  Future<List<StudySession>> loadSessions() async {
    final db = await _database.database;
    final rows = await db.query('study_sessions', orderBy: 'started_at DESC');
    return [
      for (final row in rows)
        StudySession(
          subject: row['subject'] as String,
          durationSeconds: row['duration_seconds'] as int,
          startedAt: DateTime.parse(row['started_at'] as String),
        ),
    ];
  }
}
