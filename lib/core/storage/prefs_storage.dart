import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Thin wrapper around SharedPreferences for session-level values.
class PrefsStorage {
  static const _studentJsonKey = 'student_json';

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
    await _store.setString(_studentJsonKey, jsonEncode(json));
  }

  Map<String, dynamic>? get studentJson {
    final raw = _store.getString(_studentJsonKey);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<void> clearSession() async {
    await _store.remove(_studentJsonKey);
  }
}
