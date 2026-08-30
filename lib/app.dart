import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/constants/route_names.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

class StudyPlannerApp extends StatelessWidget {
  const StudyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: RouteNames.login,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
