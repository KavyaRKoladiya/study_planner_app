import 'package:flutter/foundation.dart';

import '../../../quiz/presentation/providers/quiz_provider.dart';
import '../../domain/models/study_block.dart';

class PlannerProvider extends ChangeNotifier {
  PlannerProvider({required this.quizProvider});

  final QuizProvider quizProvider;

  List<StudyBlock> _today = const [];

  List<StudyBlock> get today => _today;

  void generateTodayPlan() {
    final averages = quizProvider.averageBySubject;
    if (averages.isEmpty) {
      _today = const [
        StudyBlock(subject: 'General revision', minutes: 45, focusLevel: 'Average'),
      ];
      notifyListeners();
      return;
    }

    _today = [
      for (final entry in averages.entries)
        StudyBlock(
          subject: entry.key,
          minutes: _minutesFor(entry.value),
          focusLevel: _labelFor(entry.value),
        ),
    ]..sort((a, b) => b.minutes.compareTo(a.minutes));
    notifyListeners();
  }

  int _minutesFor(double percent) {
    if (percent < 0.5) return 90;
    if (percent < 0.75) return 60;
    return 30;
  }

  String _labelFor(double percent) {
    if (percent < 0.5) return 'Needs Focus';
    if (percent < 0.75) return 'Average';
    return 'Good';
  }
}
