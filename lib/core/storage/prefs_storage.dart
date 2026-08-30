import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Local account + session. The profile survives logout so the student can
/// sign in again; [isLoggedInKey] is what sends them to the dashboard.
class PrefsStorage {
  static const studentJsonKey = 'student_json';
  static const activeSemesterKey = 'active_semester';
  static const passwordKey = 'account_password';
  static const isLoggedInKey = 'is_logged_in';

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

  Future<void> saveStudentJson(Map<String, dynamic> json) async {
    await _store.setString(studentJsonKey, jsonEncode(json));
  }

  Map<String, dynamic>? get studentJson {
    final raw = _store.getString(studentJsonKey);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<void> saveActiveSemester(int semester) {
    return _store.setInt(activeSemesterKey, semester);
  }

  int? get activeSemester => _store.getInt(activeSemesterKey);

  Future<void> savePassword(String password) {
    return _store.setString(passwordKey, password);
  }

  String? get password => _store.getString(passwordKey);

  Future<void> setLoggedIn(bool value) {
    return _store.setBool(isLoggedInKey, value);
  }

  bool get isLoggedIn => _store.getBool(isLoggedInKey) ?? false;

  Future<void> clearSession() async {
    await _store.setBool(isLoggedInKey, false);
  }

  Future<void> clearAccount() async {
    await _store.remove(studentJsonKey);
    await _store.remove(activeSemesterKey);
    await _store.remove(passwordKey);
    await _store.remove(isLoggedInKey);
  }
}
