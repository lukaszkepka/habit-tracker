import 'package:flutter/material.dart';

import '../../core/domain/habit_appearance.dart';
import '../../l10n/l10n.dart';
import '../theme/app_icons.dart';
import '../theme/app_tokens.dart';
import '../theme/habit_tints.dart';
import 'app_card.dart';
import 'habit_icon_tile.dart';

/// One habit in a list, as a card: tinted icon tile, name, goal text, an
/// optional trailing widget (usually a [HabitProgressIndicator]) and an
/// optional bottom row (usually [WeekDots]).
///
/// With [onToggleExpanded] set, an arrow in the bottom right corner shows and
/// hides [actions].
class HabitTile extends StatelessWidget {
  const HabitTile({
    super.key,
    required this.name,
    required this.icon,
    required this.tint,
    required this.subtitle,
    this.details,
    this.trailing,
    this.bottom,
    this.selected = false,
    this.onTap,
    this.expanded = false,
    this.onToggleExpanded,
    this.onDoubleTap,
    this.actions = const [],
  });

  final String name;
  final HabitIcon icon;
  final HabitTint tint;

  /// Goal text, e.g. "20 pages a day".
  final String subtitle;

  /// Optional extra line under [subtitle].
  final String? details;
  final Widget? trailing;
  final Widget? bottom;
  final bool selected;
  final VoidCallback? onTap;

  /// Whether [actions] are visible.
  final bool expanded;
  final VoidCallback? onToggleExpanded;

  /// Double tap on the tile, outside the arrow and [actions].
  final VoidCallback? onDoubleTap;

  /// Icon buttons shown at the bottom of the expanded tile.
  final List<Widget> actions;

  Widget _expandable(BuildContext context, Widget content) {
    final reduced = AppMotion.reduced(context);
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Must not wrap the arrow or the actions: a double tap detector above
        // them would delay their taps and take over quick repeated ones.
        InkWell(
          onDoubleTap: onDoubleTap,
          child: Padding(
            // Extra space on the right keeps the text clear of the arrow.
            padding: EdgeInsets.fromLTRB(
              AppSpacing.l,
              AppSpacing.l,
              AppSpacing.l + AppLayout.minTapTarget,
              expanded ? AppSpacing.s : AppSpacing.l,
            ),
            child: content,
          ),
        ),
        if (expanded)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.l,
              0,
              AppSpacing.l + AppLayout.minTapTarget,
              AppSpacing.l,
            ),
            child: Row(children: actions),
          ),
      ],
    );

    return Stack(
      children: [
        if (reduced)
          body
        else
          AnimatedSize(
            duration: AppMotion.medium,
            curve: AppMotion.curve,
            alignment: Alignment.topCenter,
            child: body,
          ),
        Positioned(
          right: AppSpacing.l,
          bottom: AppSpacing.l,
          child: IconButton(
            tooltip: expanded
                ? context.l10n.hideOptions
                : context.l10n.showOptions,
            onPressed: onToggleExpanded,
            icon: AnimatedRotation(
              turns: expanded ? 0.5 : 0,
              duration: reduced ? Duration.zero : AppMotion.medium,
              curve: AppMotion.curve,
              child: const Icon(AppIcons.expand),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final captionStyle = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            HabitIconTile(icon: icon, tint: tint),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(subtitle, style: captionStyle),
                  if (details != null) Text(details!, style: captionStyle),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: AppSpacing.m),
              trailing!,
            ],
          ],
        ),
        if (bottom != null) ...[const SizedBox(height: AppSpacing.m), bottom!],
      ],
    );

    return Semantics(
      selected: selected,
      button: onTap != null,
      child: AppCard(
        // An expandable tile pads its parts itself, so that the double tap
        // works up to the edges.
        padding: onToggleExpanded == null
            ? const EdgeInsets.all(AppSpacing.l)
            : EdgeInsets.zero,
        glow: context.habitTints.glow(tint),
        selected: selected,
        onTap: onTap,
        // An expandable tile detects it itself, only around its content.
        onDoubleTap: onToggleExpanded == null ? onDoubleTap : null,
        child: onToggleExpanded == null
            ? content
            : _expandable(context, content),
      ),
    );
  }
}
