import 'package:flutter/foundation.dart';

import '../../data/materials_local_data_source.dart';
import '../../domain/models/subject.dart';
import '../../domain/models/topic_material.dart';

class MaterialsProvider extends ChangeNotifier {
  MaterialsProvider(this._dataSource);

  final MaterialsLocalDataSource _dataSource;

  List<Subject> _subjects = const [];
  List<TopicMaterial> _topicMaterials = const [];
  int? _semester;

  List<Subject> get subjects => _subjects;

  List<TopicMaterial> get topicMaterials => _topicMaterials;

  int? get semester => _semester;

  void loadForSemester(int semester) {
    applyActiveSemester(semester);
    notifyListeners();
  }

  /// Used by [ChangeNotifierProxyProvider] so we do not notify during build.
  void applyActiveSemester(int? semester) {
    if (semester == null) {
      _semester = null;
      _subjects = const [];
      _topicMaterials = const [];
      return;
    }
    if (_semester == semester) return;
    _semester = semester;
    _subjects = _dataSource.subjectsForSemester(semester);
  }

  void clear() {
    applyActiveSemester(null);
    notifyListeners();
  }

  void loadMaterialsForSubject(String subjectId) {
    _topicMaterials = _dataSource.materialsForSubject(subjectId);
    notifyListeners();
  }
}
