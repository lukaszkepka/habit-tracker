import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Section title in `titleMedium` / `onSurface`, with an optional muted hint
/// line and trailing action.
class SectionHeader extends StatelessWidget {
  const SectionHeader(
    this.title, {
    super.key,
    this.hint,
    this.action,
    this.padding = const EdgeInsets.fromLTRB(
      AppSpacing.l,
      AppSpacing.xxl,
      AppSpacing.l,
      AppSpacing.m,
    ),
  });

  final String title;
  final String? hint;
  final Widget? action;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
                if (hint != null) ...[
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    hint!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}
