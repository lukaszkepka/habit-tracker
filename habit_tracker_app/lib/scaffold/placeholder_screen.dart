import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../ui/components/empty_state.dart';

/// Body for screens that are not implemented yet.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    super.key,
    required this.icon,
    required this.message,
  });

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: icon,
      title: context.l10n.comingSoon,
      message: message,
    );
  }
}
