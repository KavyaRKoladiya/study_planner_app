import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/planner_provider.dart';

class PlannerScreen extends StatefulWidget {
  const PlannerScreen({super.key});

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlannerProvider>().generateTodayPlan();
    });
  }

  @override
  Widget build(BuildContext context) {
    final planner = context.watch<PlannerProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Study planner')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: planner.today.length,
        itemBuilder: (context, index) {
          final block = planner.today[index];
          return Card(
            child: ListTile(
              title: Text(block.subject),
              subtitle: Text(block.focusLevel),
              trailing: Text('${block.minutes} min'),
            ),
          );
        },
      ),
    );
  }
}
