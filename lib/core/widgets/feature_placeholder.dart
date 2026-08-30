import 'package:flutter/material.dart';

import '../constants/route_names.dart';

class FeaturePlaceholder extends StatelessWidget {
  const FeaturePlaceholder({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(subtitle, style: Theme.of(context).textTheme.bodyLarge),
            const Spacer(),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  RouteNames.dashboard,
                  (route) => false,
                );
              },
              child: const Text('Back to dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}
