import 'package:shared_preferences/shared_preferences.dart';

/// Thin wrapper around SharedPreferences for session-level values.
class PrefsStorage {
  static const _studentNameKey = 'student_name';
  static const _semesterKey = 'semester';

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get _store {
    final prefs = _prefs;
    if (prefs == null) {
      throw StateError('PrefsStorage.init() must be called before use.');
    }
    return prefs;
  }

  Future<void> saveSession({required String name, required int semester}) async {
    await _store.setString(_studentNameKey, name);
    await _store.setInt(_semesterKey, semester);
  }

  String? get studentName => _store.getString(_studentNameKey);

  int? get semester => _store.getInt(_semesterKey);

  Future<void> clearSession() async {
    await _store.remove(_studentNameKey);
    await _store.remove(_semesterKey);
  }
}
