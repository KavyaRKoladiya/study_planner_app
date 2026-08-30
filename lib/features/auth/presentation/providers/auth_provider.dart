import 'package:flutter/foundation.dart';

import '../../data/auth_local_data_source.dart';
import '../../domain/models/student.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._dataSource);

  final AuthLocalDataSource _dataSource;

  Student? _student;
  int? _activeSemester;

  Student? get student => _student;

  bool get isLoggedIn => _student != null;

  /// Semester used to filter subjects across materials, quizzes, and planner.
  int? get activeSemester => _activeSemester ?? _student?.semester;

  void restoreSession() {
    if (!_dataSource.isLoggedIn) {
      _student = null;
      _activeSemester = null;
      notifyListeners();
      return;
    }
    _student = _dataSource.readStudent();
    _activeSemester = _dataSource.readActiveSemester();
    notifyListeners();
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required int semester,
  }) async {
    final student = Student(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name.trim(),
      email: email.trim().toLowerCase(),
      semester: semester,
    );
    await _dataSource.saveStudent(student);
    await _dataSource.savePassword(password);
    await _dataSource.setLoggedIn(true);
    _student = student;
    _activeSemester = semester;
    notifyListeners();
  }

  /// Returns an error message when credentials do not match; otherwise null.
  /// On success, [activeSemester] is restored from the saved preference.
  Future<String?> login({
    required String identifier,
    required String password,
  }) async {
    final account = _dataSource.readStudent();
    final storedPassword = _dataSource.readPassword();
    if (account == null || storedPassword == null) {
      return 'No account found. Create one first.';
    }

    final id = identifier.trim();
    final matchesEmail = account.email.toLowerCase() == id.toLowerCase();
    final matchesStudentId = account.id == id;
    if ((!matchesEmail && !matchesStudentId) || storedPassword != password) {
      return 'Email / Student ID or password is incorrect.';
    }

    await _dataSource.setLoggedIn(true);
    _student = account;
    _activeSemester = _dataSource.readActiveSemester() ?? account.semester;
    notifyListeners();
    return null;
  }

  Future<String?> resetPassword({
    required String identifier,
    required String newPassword,
  }) async {
    final account = _dataSource.readStudent();
    if (account == null) {
      return 'No account found. Create one first.';
    }
    final id = identifier.trim();
    final matchesEmail = account.email.toLowerCase() == id.toLowerCase();
    final matchesStudentId = account.id == id;
    if (!matchesEmail && !matchesStudentId) {
      return 'No account matches that email or student ID.';
    }
    if (newPassword.length < 6) {
      return 'Password must be at least 6 characters.';
    }
    await _dataSource.savePassword(newPassword);
    return null;
  }

  Future<void> updateSemester(int semester) async {
    final current = _student;
    if (current == null) return;

    final updated = current.copyWith(semester: semester);
    await _dataSource.saveStudent(updated);
    _student = updated;
    _activeSemester = semester;
    notifyListeners();
  }

  Future<void> logout() async {
    await _dataSource.clearSession();
    _student = null;
    _activeSemester = null;
    notifyListeners();
  }
}
