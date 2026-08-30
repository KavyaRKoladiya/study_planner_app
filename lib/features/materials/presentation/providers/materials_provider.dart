import 'package:flutter/foundation.dart';

import '../../data/materials_local_data_source.dart';
import '../../domain/models/subject.dart';

class MaterialsProvider extends ChangeNotifier {
  MaterialsProvider(this._dataSource);

  final MaterialsLocalDataSource _dataSource;

  List<Subject> _subjects = const [];
  int? _semester;

  List<Subject> get subjects => _subjects;

  int? get semester => _semester;

  void loadForSemester(int semester) {
    _semester = semester;
    _subjects = _dataSource.subjectsForSemester(semester);
    notifyListeners();
  }
}
