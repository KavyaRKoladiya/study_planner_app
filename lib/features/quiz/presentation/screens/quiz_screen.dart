import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
    final quiz = context.watch<QuizProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Quizzes')),
      body: quiz.history.isEmpty
          ? const Center(child: Text('No quiz attempts yet.'))
          : ListView.builder(
              itemCount: quiz.history.length,
              itemBuilder: (context, index) {
                final result = quiz.history[index];
                return ListTile(
                  title: Text(result.subjectId),
                  subtitle: Text(result.timestamp.toLocal().toString()),
                  trailing: Text('${result.score}/${result.maxScore}'),
                );
              },
            ),
    );
  }
}
