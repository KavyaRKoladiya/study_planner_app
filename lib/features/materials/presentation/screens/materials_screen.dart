import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/materials_provider.dart';

class MaterialsScreen extends StatefulWidget {
  const MaterialsScreen({super.key});

  @override
  State<MaterialsScreen> createState() => _MaterialsScreenState();
}

class _MaterialsScreenState extends State<MaterialsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final semester =
          context.read<AuthProvider>().student?.semester ?? 3;
      context.read<MaterialsProvider>().loadForSemester(semester);
    });
  }

  @override
  Widget build(BuildContext context) {
    final materials = context.watch<MaterialsProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Study materials')),
      body: materials.subjects.isEmpty
          ? const Center(child: Text('No subjects for this semester yet.'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: materials.subjects.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final subject = materials.subjects[index];
                return Card(
                  child: ListTile(
                    title: Text(subject.name),
                    subtitle: Text(
                      '${subject.code} · ${subject.chapters.length} chapters',
                    ),
                  ),
                );
              },
            ),
    );
  }
}
