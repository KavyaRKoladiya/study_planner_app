import '../../../../core/storage/prefs_storage.dart';
import '../domain/models/student.dart';

class AuthLocalDataSource {
  AuthLocalDataSource(this._prefs);

  final PrefsStorage _prefs;

  Future<void> saveStudent(Student student) {
    return _prefs.saveStudentJson(student.toJson());
  }

  Student? readStudent() {
    final json = _prefs.studentJson;
    if (json == null) return null;
    return Student.fromJson(json);
  }

  Future<void> clear() => _prefs.clearSession();
}
