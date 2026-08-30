import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';

class SemesterSelector extends StatelessWidget {
  const SemesterSelector({
    super.key,
    required this.selectedSemester,
    required this.onSelected,
  });

  final int? selectedSemester;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Computer Engineering semester',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1.6,
          children: [
            for (final semester in AppConstants.semesters)
              _SemesterChip(
                semester: semester,
                selected: semester == selectedSemester,
                onTap: () => onSelected(semester),
              ),
          ],
        ),
      ],
    );
  }
}

class _SemesterChip extends StatelessWidget {
  const _SemesterChip({
    required this.semester,
    required this.selected,
    required this.onTap,
  });

  final int semester;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: 'Semester $semester',
      child: Material(
        color: selected ? scheme.primary : scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Center(
            child: Text(
              'Sem $semester',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: selected ? scheme.onPrimary : scheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
