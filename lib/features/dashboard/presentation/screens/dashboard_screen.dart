import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/route_names.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../auth/presentation/widgets/semester_selector.dart';
import '../providers/dashboard_provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().refresh();
    });
  }

  Future<void> _changeSemester(BuildContext context) async {
    final auth = context.read<AuthProvider>();
    final current = auth.activeSemester;
    if (current == null) return;

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: SemesterSelector(
            selectedSemester: current,
            onSelected: (semester) async {
              await auth.updateSemester(semester);
              if (sheetContext.mounted) Navigator.of(sheetContext).pop();
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final student = context.watch<AuthProvider>().student;
    final snapshot = context.watch<DashboardProvider>().snapshot;
    final averages = snapshot.quizAverages.entries.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            tooltip: 'Log out',
            onPressed: () async {
              await context.read<AuthProvider>().logout();
              if (!context.mounted) return;
              Navigator.of(context).pushNamedAndRemoveUntil(
                RouteNames.login,
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            student == null
                ? 'Welcome'
                : 'Hi ${student.name} · Semester ${student.semester}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          TextButton(
            onPressed: student == null ? null : () => _changeSemester(context),
            child: const Text('Change semester'),
          ),
          const SizedBox(height: 8),
          Text(
            snapshot.focusSubjects.isEmpty
                ? 'No weak subjects yet — take a quiz to personalize your plan.'
                : 'Needs focus: ${snapshot.focusSubjects.join(', ')}',
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 180,
            child: averages.isEmpty
                ? const Center(child: Text('Quiz performance will appear here.'))
                : BarChart(
                    BarChartData(
                      titlesData: FlTitlesData(
                        topTitles: const AxisTitles(),
                        rightTitles: const AxisTitles(),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final index = value.toInt();
                              if (index < 0 || index >= averages.length) {
                                return const SizedBox.shrink();
                              }
                              return Text(
                                averages[index].key,
                                style: const TextStyle(fontSize: 10),
                              );
                            },
                          ),
                        ),
                      ),
                      barGroups: [
                        for (var i = 0; i < averages.length; i++)
                          BarChartGroupData(
                            x: i,
                            barRods: [
                              BarChartRodData(
                                toY: averages[i].value * 100,
                                width: 16,
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _NavChip(
                label: 'Materials',
                route: RouteNames.materials,
              ),
              _NavChip(label: 'Quiz', route: RouteNames.quiz),
              _NavChip(label: 'Timer', route: RouteNames.timer),
              _NavChip(label: 'Planner', route: RouteNames.planner),
            ],
          ),
        ],
      ),
    );
  }
}

class _NavChip extends StatelessWidget {
  const _NavChip({required this.label, required this.route});

  final String label;
  final String route;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: () => Navigator.of(context).pushNamed(route),
    );
  }
}
