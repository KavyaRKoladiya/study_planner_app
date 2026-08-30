import '../../../../core/storage/prefs_storage.dart';
import '../domain/models/student.dart';

class AuthLocalDataSource {
  AuthLocalDataSource(this._prefs);

  final PrefsStorage _prefs;

  Future<void> saveStudent(Student student) async {
    await _prefs.saveStudentJson(student.toJson());
    await _prefs.saveActiveSemester(student.semester);
  }

  Future<void> savePassword(String password) {
    return _prefs.savePassword(password);
  }

  Future<void> setLoggedIn(bool value) {
    return _prefs.setLoggedIn(value);
  }

  bool get isLoggedIn => _prefs.isLoggedIn;

  Student? readStudent() {
    final json = _prefs.studentJson;
    if (json == null) return null;
    return Student.fromJson(json);
  }

  String? readPassword() => _prefs.password;

  int? readActiveSemester() {
    return _prefs.activeSemester ?? readStudent()?.semester;
  }

  Future<void> clearSession() => _prefs.clearSession();
}
