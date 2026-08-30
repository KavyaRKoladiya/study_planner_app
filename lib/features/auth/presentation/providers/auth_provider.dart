import 'package:flutter/foundation.dart';

import '../../data/auth_local_data_source.dart';
import '../../domain/models/student.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._dataSource);

  final AuthLocalDataSource _dataSource;

  Student? _student;

  Student? get student => _student;

  bool get isLoggedIn => _student != null;

  void restoreSession() {
    _student = _dataSource.readStudent();
    notifyListeners();
  }

  Future<void> login({required String name, required int semester}) async {
    final student = Student(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name.trim(),
      semester: semester,
    );
    await _dataSource.saveStudent(student);
    _student = student;
    notifyListeners();
  }

  Future<void> logout() async {
    await _dataSource.clear();
    _student = null;
    notifyListeners();
  }
}
