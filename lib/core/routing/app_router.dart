import 'package:flutter/material.dart';

import '../constants/route_names.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/materials/presentation/screens/materials_screen.dart';
import '../../features/planner/presentation/screens/planner_screen.dart';
import '../../features/quiz/presentation/screens/quiz_screen.dart';
import '../../features/timer/presentation/screens/timer_screen.dart';

class AppRouter {
  const AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.login:
        return _page(const LoginScreen());
      case RouteNames.register:
        return _page(const RegisterScreen());
      case RouteNames.dashboard:
        return _page(const DashboardScreen());
      case RouteNames.materials:
        return _page(const MaterialsScreen());
      case RouteNames.quiz:
        return _page(const QuizScreen());
      case RouteNames.timer:
        return _page(const TimerScreen());
      case RouteNames.planner:
        return _page(const PlannerScreen());
      default:
        return _page(
          Scaffold(
            body: Center(child: Text('Unknown route: ${settings.name}')),
          ),
        );
    }
  }

  static MaterialPageRoute<void> _page(Widget child) {
    return MaterialPageRoute<void>(builder: (_) => child);
  }
}
