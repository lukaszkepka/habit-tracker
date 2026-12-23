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
    this.secondaryCaption,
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

  /// Second muted line, below [caption].
  final String? secondaryCaption;

  /// Top-left, e.g. a [HabitIconTile].
  final Widget? leading;

  /// Trailing visual.
  final Widget? visual;

  /// Visual in the right two thirds of the card, e.g. [HabitBars].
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
        DefaultTextStyle.merge(
          style: numberStyle,
          // Next to [side] the number shrinks instead of breaking.
          child: side == null
              ? value
              : FittedBox(fit: BoxFit.scaleDown, child: value),
        ),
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
        if (secondaryCaption != null) ...[
          const SizedBox(height: AppSpacing.s),
          Text(
            secondaryCaption!,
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
              : Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.m),
                        child: content,
                      ),
                    ),
                    Expanded(flex: 2, child: side!),
                  ],
                ),
        ),
      ),
    );
  }
}
