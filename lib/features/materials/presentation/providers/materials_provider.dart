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
    _semester = semester;
    _subjects = _dataSource.subjectsForSemester(semester);
    notifyListeners();
  }

  void loadMaterialsForSubject(String subjectId) {
    _topicMaterials = _dataSource.materialsForSubject(subjectId);
    notifyListeners();
  }
}
