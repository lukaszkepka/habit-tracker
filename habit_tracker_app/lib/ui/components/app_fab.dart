import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Circular `primary` [FloatingActionButton] with the accent glow shadow.
class AppFab extends StatelessWidget {
  const AppFab({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: context.appShadows.fab,
      ),
      child: FloatingActionButton(
        onPressed: onPressed,
        tooltip: tooltip,
        child: Icon(icon),
      ),
    );
  }
}
