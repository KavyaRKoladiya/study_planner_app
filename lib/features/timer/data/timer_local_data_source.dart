import '../../../../core/database/app_database.dart';
import '../domain/models/study_session.dart';

class TimerLocalDataSource {
  TimerLocalDataSource(this._database);

  final AppDatabase _database;

  Future<void> saveSession(StudySession session) async {
    final db = await _database.database;
    await db.insert('study_sessions', {
      'subject_id': session.subjectId,
      'duration_minutes': session.durationInMinutes,
      'date': session.date.toIso8601String(),
    });
  }

  Future<List<StudySession>> loadSessions() async {
    final db = await _database.database;
    final rows = await db.query('study_sessions', orderBy: 'date DESC');
    return [
      for (final row in rows)
        StudySession.fromJson({
          'subjectId': row['subject_id'],
          'durationInMinutes': row['duration_minutes'],
          'date': row['date'],
        }),
    ];
  }
}
