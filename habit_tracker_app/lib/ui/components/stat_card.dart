import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';
import 'app_card.dart';

/// Card with a big number, a muted caption and one visual (ring, bar or
/// sparkline). Caption pattern: [captionEmphasis] bold in `onSurface`
/// followed by [caption] in `onSurfaceVariant`, e.g. **"43%"** "this week".
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.value,
    this.captionEmphasis,
    this.caption,
    this.leading,
    this.visual,
    this.side,
    this.hero = false,
    this.glow,
    this.semanticsLabel,
  });

  /// The number, usually an [AnimatedCount] or a [Text].
  final Widget value;
  final String? captionEmphasis;
  final String? caption;

  /// Top-left, e.g. a [HabitIconTile].
  final Widget? leading;

  /// Trailing visual.
  final Widget? visual;

  /// Visual filling the space to the right of the text, e.g. [HabitBars].
  final Widget? side;

  /// Uses `displaySmall` for the number and the large radius.
  final bool hero;
  final Color? glow;

  /// Summary read by screen readers instead of the card's parts.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final numberStyle =
        (hero ? theme.textTheme.displaySmall : theme.textTheme.headlineSmall)
            ?.copyWith(color: scheme.onSurface);

    final text = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (leading != null) ...[
          leading!,
          const SizedBox(height: AppSpacing.m),
        ],
        DefaultTextStyle.merge(style: numberStyle, child: value),
        if (captionEmphasis != null || caption != null) ...[
          const SizedBox(height: AppSpacing.xxs),
          Text.rich(
            TextSpan(
              children: [
                if (captionEmphasis != null)
                  TextSpan(
                    text: captionEmphasis,
                    style: TextStyle(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                if (captionEmphasis != null && caption != null)
                  const TextSpan(text: ' '),
                if (caption != null) TextSpan(text: caption),
              ],
            ),
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );

    final content = visual == null
        ? text
        // Wraps the visual below the text when space (or text scale) is tight.
        : Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.m,
            runSpacing: AppSpacing.l,
            children: [text, visual!],
          );

    return Semantics(
      container: true,
      label: semanticsLabel,
      excludeSemantics: semanticsLabel != null,
      child: AppCard(
        radius: hero ? AppRadius.l : AppRadius.m,
        glow: glow,
        child: SizedBox(
          width: double.infinity,
          child: side == null
              ? content
              : LayoutBuilder(
                  builder: (context, constraints) => Row(
                    children: [
                      // Large text must not push the visual out of the card.
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: constraints.maxWidth / 2,
                        ),
                        child: content,
                      ),
                      const SizedBox(width: AppSpacing.l),
                      Expanded(child: side!),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
