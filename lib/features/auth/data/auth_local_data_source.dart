import '../../../../core/storage/prefs_storage.dart';
import '../domain/models/student.dart';

class AuthLocalDataSource {
  AuthLocalDataSource(this._prefs);

  final PrefsStorage _prefs;

  Future<void> saveStudent(Student student) {
    return _prefs.saveSession(name: student.name, semester: student.semester);
  }

  Student? readStudent() {
    final name = _prefs.studentName;
    final semester = _prefs.semester;
    if (name == null || semester == null) return null;
    return Student(name: name, semester: semester);
  }

  Future<void> clear() => _prefs.clearSession();
}
