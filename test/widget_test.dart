import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:study_planner_app/app.dart';
import 'package:study_planner_app/core/constants/app_constants.dart';
import 'package:study_planner_app/core/database/app_database.dart';
import 'package:study_planner_app/core/storage/prefs_storage.dart';
import 'package:study_planner_app/features/auth/data/auth_local_data_source.dart';
import 'package:study_planner_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_planner_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:study_planner_app/features/materials/data/materials_local_data_source.dart';
import 'package:study_planner_app/features/materials/presentation/providers/materials_provider.dart';
import 'package:study_planner_app/features/planner/presentation/providers/planner_provider.dart';
import 'package:study_planner_app/features/quiz/data/quiz_local_data_source.dart';
import 'package:study_planner_app/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:study_planner_app/features/timer/data/timer_local_data_source.dart';
import 'package:study_planner_app/features/timer/presentation/providers/timer_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Login screen shows Study Planner', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = PrefsStorage();
    await prefs.init();
    final database = AppDatabase();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<AppDatabase>.value(value: database),
          Provider<PrefsStorage>.value(value: prefs),
          ChangeNotifierProvider(
            create: (_) => AuthProvider(AuthLocalDataSource(prefs)),
          ),
          ChangeNotifierProvider(
            create: (_) => MaterialsProvider(MaterialsLocalDataSource()),
          ),
          ChangeNotifierProvider(
            create: (_) => QuizProvider(QuizLocalDataSource(database)),
          ),
          ChangeNotifierProvider(
            create: (context) => TimerProvider(
              TimerLocalDataSource(context.read<AppDatabase>()),
            ),
          ),
          ChangeNotifierProvider(
            create: (context) => PlannerProvider(
              quizProvider: context.read<QuizProvider>(),
            ),
          ),
          ChangeNotifierProvider(
            create: (context) => DashboardProvider(
              quizProvider: context.read<QuizProvider>(),
              timerProvider: context.read<TimerProvider>(),
              plannerProvider: context.read<PlannerProvider>(),
            ),
          ),
        ],
        child: const StudyPlannerApp(),
      ),
    );

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
