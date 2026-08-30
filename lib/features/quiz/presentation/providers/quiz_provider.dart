import 'package:flutter/foundation.dart';

import '../../data/quiz_local_data_source.dart';
import '../../domain/models/quiz_result.dart';

class QuizProvider extends ChangeNotifier {
  QuizProvider(this._dataSource);

  final QuizLocalDataSource _dataSource;

  List<QuizResult> _history = const [];

  List<QuizResult> get history => _history;

  Map<String, double> get averageBySubject {
    final totals = <String, List<double>>{};
    for (final result in _history) {
      totals.putIfAbsent(result.subjectId, () => []).add(result.percent);
    }
    return {
      for (final entry in totals.entries)
        entry.key: entry.value.reduce((a, b) => a + b) / entry.value.length,
    };
  }

  Future<void> loadHistory() async {
    _history = await _dataSource.loadResults();
    notifyListeners();
  }

  Future<void> recordResult(QuizResult result) async {
    await _dataSource.saveResult(result);
    await loadHistory();
  }
}
