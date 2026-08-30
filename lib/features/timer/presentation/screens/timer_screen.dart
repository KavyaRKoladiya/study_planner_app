import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../materials/presentation/providers/materials_provider.dart';
import '../providers/timer_provider.dart';

class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  String _format(int seconds) {
    final hours = (seconds ~/ 3600).toString().padLeft(2, '0');
    final minutes = ((seconds % 3600) ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<TimerProvider>();
    final subjects = context.watch<MaterialsProvider>().subjects;
    final selectedId = subjects.any((subject) => subject.id == timer.subjectId)
        ? timer.subjectId
        : (subjects.isEmpty ? null : subjects.first.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Study timer')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            if (subjects.isEmpty)
              const Text('No subjects for the selected semester.')
            else
              DropdownButtonFormField<String>(
                initialValue: selectedId,
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final subject in subjects)
                    DropdownMenuItem(
                      value: subject.id,
                      child: Text(subject.name),
                    ),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  context.read<TimerProvider>().setSubjectId(value);
                },
              ),
            const SizedBox(height: 16),
            Text(
              _format(timer.elapsedSeconds),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              children: [
                FilledButton(
                  onPressed: timer.isRunning ? null : timer.start,
                  child: const Text('Start'),
                ),
                FilledButton.tonal(
                  onPressed: timer.isRunning ? timer.pause : null,
                  child: const Text('Pause'),
                ),
                OutlinedButton(
                  onPressed: timer.stop,
                  child: const Text('Stop'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
