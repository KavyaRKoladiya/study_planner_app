import 'package:flutter/material.dart';

/// Centered card used by login and registration.
class AuthCard extends StatelessWidget {
  const AuthCard({
    super.key,
    required this.child,
    this.maxWidth = 450,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Card(
          elevation: 2,
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: child,
          ),
        ),
      ),
    );
  }
}
