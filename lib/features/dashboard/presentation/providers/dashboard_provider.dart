import 'package:flutter/foundation.dart';

import '../../../planner/presentation/providers/planner_provider.dart';
import '../../../quiz/presentation/providers/quiz_provider.dart';
import '../../../timer/presentation/providers/timer_provider.dart';

class DashboardSnapshot {
  const DashboardSnapshot({
    required this.focusSubjects,
    required this.quizAverages,
    required this.studySeconds,
    required this.todayBlocks,
  });

  final List<String> focusSubjects;
  final Map<String, double> quizAverages;
  final Map<String, int> studySeconds;
  final int todayBlocks;
}

class DashboardProvider extends ChangeNotifier {
  DashboardProvider({
    required this.quizProvider,
    required this.timerProvider,
    required this.plannerProvider,
  });

  final QuizProvider quizProvider;
  final TimerProvider timerProvider;
  final PlannerProvider plannerProvider;

  DashboardSnapshot get snapshot {
    final averages = quizProvider.averageBySubject;
    final focus = averages.entries
        .where((entry) => entry.value < 0.5)
        .map((entry) => entry.key)
        .toList();

    return DashboardSnapshot(
      focusSubjects: focus,
      quizAverages: averages,
      studySeconds: timerProvider.minutesBySubject,
      todayBlocks: plannerProvider.today.length,
    );
  }

  Future<void> refresh() async {
    await quizProvider.loadHistory();
    await timerProvider.loadHistory();
    plannerProvider.generateTodayPlan();
    notifyListeners();
  }
}
