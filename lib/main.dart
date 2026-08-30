import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'core/database/app_database.dart';
import 'core/storage/prefs_storage.dart';
import 'features/auth/data/auth_local_data_source.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/dashboard/presentation/providers/dashboard_provider.dart';
import 'features/materials/data/materials_local_data_source.dart';
import 'features/materials/presentation/providers/materials_provider.dart';
import 'features/planner/presentation/providers/planner_provider.dart';
import 'features/quiz/data/quiz_local_data_source.dart';
import 'features/quiz/presentation/providers/quiz_provider.dart';
import 'features/timer/data/timer_local_data_source.dart';
import 'features/timer/presentation/providers/timer_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = AppDatabase();
  final prefs = PrefsStorage();
  await prefs.init();

  runApp(
    MultiProvider(
      providers: [
        Provider<AppDatabase>.value(value: database),
        Provider<PrefsStorage>.value(value: prefs),
        ChangeNotifierProvider(
          create: (context) => AuthProvider(
            AuthLocalDataSource(context.read<PrefsStorage>()),
          )..restoreSession(),
        ),
        ChangeNotifierProxyProvider<AuthProvider, MaterialsProvider>(
          create: (_) => MaterialsProvider(MaterialsLocalDataSource()),
          update: (_, auth, materials) {
            final provider =
                materials ?? MaterialsProvider(MaterialsLocalDataSource());
            provider.applyActiveSemester(auth.activeSemester);
            return provider;
          },
        ),
        ChangeNotifierProvider(
          create: (context) => QuizProvider(
            QuizLocalDataSource(context.read<AppDatabase>()),
          ),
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
}
