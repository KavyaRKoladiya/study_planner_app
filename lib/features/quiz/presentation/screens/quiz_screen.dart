import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../materials/presentation/providers/materials_provider.dart';
import '../providers/quiz_provider.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuizProvider>().loadHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final semester = context.watch<AuthProvider>().activeSemester;
    final subjects = context.watch<MaterialsProvider>().subjects;
    final subjectIds = subjects.map((subject) => subject.id).toSet();
    final history = context
        .watch<QuizProvider>()
        .history
        .where((result) => subjectIds.contains(result.subjectId))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          semester == null ? 'Quizzes' : 'Semester $semester quizzes',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Subjects this semester', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (subjects.isEmpty)
            const Text('No subjects for the selected semester.')
          else
            for (final subject in subjects)
              ListTile(
                title: Text(subject.name),
                subtitle: Text(subject.id),
              ),
          const Divider(height: 32),
          Text('Past attempts', style: Theme.of(context).textTheme.titleMedium),
          if (history.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 16),
              child: Text('No quiz attempts for this semester yet.'),
            )
          else
            for (final result in history)
              ListTile(
                title: Text(result.subjectId),
                subtitle: Text(result.timestamp.toLocal().toString()),
                trailing: Text('${result.score}/${result.maxScore}'),
              ),
        ],
      ),
    );
  }
}
