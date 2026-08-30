import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/materials_provider.dart';

class MaterialsScreen extends StatelessWidget {
  const MaterialsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final semester = context.watch<AuthProvider>().activeSemester;
    final materials = context.watch<MaterialsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          semester == null
              ? 'Study materials'
              : 'Semester $semester materials',
        ),
      ),
      body: materials.subjects.isEmpty
          ? Center(
              child: Text(
                semester == null
                    ? 'Select a semester on the login screen first.'
                    : 'No subjects for semester $semester yet.',
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: materials.subjects.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final subject = materials.subjects[index];
                return Card(
                  child: ListTile(
                    title: Text(subject.name),
                    subtitle: Text(subject.id),
                  ),
                );
              },
            ),
    );
  }
}
