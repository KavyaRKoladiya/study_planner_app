import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:study_planner_app/app.dart';
import 'package:study_planner_app/core/database/app_database.dart';
import 'package:study_planner_app/core/storage/prefs_storage.dart';
import 'package:study_planner_app/features/auth/data/auth_local_data_source.dart';
import 'package:study_planner_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_planner_app/features/auth/presentation/screens/register_screen.dart';
import 'package:study_planner_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:study_planner_app/features/materials/data/materials_local_data_source.dart';
import 'package:study_planner_app/features/materials/presentation/providers/materials_provider.dart';
import 'package:study_planner_app/features/planner/presentation/providers/planner_provider.dart';
import 'package:study_planner_app/features/quiz/data/quiz_local_data_source.dart';
import 'package:study_planner_app/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:study_planner_app/features/timer/data/timer_local_data_source.dart';
import 'package:study_planner_app/features/timer/presentation/providers/timer_provider.dart';

Widget _app({required PrefsStorage prefs, required AppDatabase database}) {
  return MultiProvider(
    providers: [
      Provider<AppDatabase>.value(value: database),
      Provider<PrefsStorage>.value(value: prefs),
      ChangeNotifierProvider(
        create: (_) => AuthProvider(AuthLocalDataSource(prefs))..restoreSession(),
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
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Login screen links to sign up', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = PrefsStorage();
    await prefs.init();

    await tester.pumpWidget(_app(prefs: prefs, database: AppDatabase()));

    expect(find.text('Welcome back! Sign in to access your study schedule'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('New student? Create an account'), findsOneWidget);
  });

  testWidgets('Register screen shows account form', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = PrefsStorage();
    await prefs.init();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => AuthProvider(AuthLocalDataSource(prefs)),
          ),
        ],
        child: const MaterialApp(home: RegisterScreen()),
      ),
    );

    expect(
      find.text(
        'Create your student account to personalize your syllabus and schedule',
      ),
      findsOneWidget,
    );
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Already have an account? Log In'), findsOneWidget);
    expect(find.text('Sem 1'), findsOneWidget);
    expect(find.text('Sem 8'), findsOneWidget);
  });

  testWidgets('Register persists student and semester', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = PrefsStorage();
    await prefs.init();
    final auth = AuthProvider(AuthLocalDataSource(prefs));

    await auth.register(
      name: 'Priya',
      email: 'priya@college.edu',
      password: 'secret1',
      semester: 5,
    );

    expect(auth.activeSemester, 5);
    expect(prefs.activeSemester, 5);
    expect(prefs.studentJson?['name'], 'Priya');
    expect(prefs.studentJson?['email'], 'priya@college.edu');
    expect(prefs.isLoggedIn, isTrue);

    await auth.logout();
    expect(auth.isLoggedIn, isFalse);

    final restored = AuthProvider(AuthLocalDataSource(prefs))..restoreSession();
    expect(restored.isLoggedIn, isFalse);

    final error = await restored.login(
      identifier: 'priya@college.edu',
      password: 'secret1',
    );
    expect(error, isNull);
    expect(restored.activeSemester, 5);
    final studentId = restored.student!.id;
    await restored.logout();
    final byId = await restored.login(
      identifier: studentId,
      password: 'secret1',
    );
    expect(byId, isNull);
    expect(restored.activeSemester, 5);

    final materials = MaterialsProvider(MaterialsLocalDataSource())
      ..applyActiveSemester(restored.activeSemester);
    expect(materials.subjects.every((subject) => subject.semester == 5), isTrue);
  });
}
