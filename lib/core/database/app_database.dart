import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Central SQLite access. Feature data sources call [database] instead of
/// opening their own connections.
class AppDatabase {
  static const _name = 'study_planner.db';
  static const _version = 2;

  Database? _db;

  Future<Database> get database async {
    return _db ??= await _open();
  }

  Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    return openDatabase(
      join(dbPath, _name),
      version: _version,
      onCreate: (db, version) async {
        await _createV2(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('DROP TABLE IF EXISTS quiz_results');
          await db.execute('DROP TABLE IF EXISTS study_sessions');
          await _createV2(db);
        }
      },
    );
  }

  Future<void> _createV2(Database db) async {
    await db.execute('''
      CREATE TABLE quiz_results (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        subject_id TEXT NOT NULL,
        score INTEGER NOT NULL,
        max_score INTEGER NOT NULL,
        timestamp TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE study_sessions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        subject_id TEXT NOT NULL,
        duration_minutes INTEGER NOT NULL,
        date TEXT NOT NULL
      )
    ''');
  }
}
