import 'package:flutter/material.dart';

import '../../core/domain/habit_appearance.dart';
import '../theme/app_icons.dart';
import '../theme/app_tokens.dart';
import '../theme/habit_tints.dart';
import 'habit_icon_tile.dart';

/// Swatches of all habit colors, one of them selected.
class HabitTintPicker extends StatelessWidget {
  const HabitTintPicker({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  static const double _swatchSize = 32;

  final HabitTint selected;
  final ValueChanged<HabitTint> onSelected;

  @override
  Widget build(BuildContext context) {
    final tints = context.habitTints;
    return Wrap(
      children: [
        for (final tint in HabitTint.values)
          _Option(
            label: tint.label,
            selected: tint == selected,
            onTap: () => onSelected(tint),
            child: Container(
              width: _swatchSize,
              height: _swatchSize,
              decoration: BoxDecoration(
                color: tints.of(tint),
                shape: BoxShape.circle,
                border: tint == selected ? _selectedBorder(context) : null,
              ),
              child: tint == selected
                  ? Icon(
                      AppIcons.check,
                      size: AppIconSize.small,
                      color: tints.onTint,
                    )
                  : null,
            ),
          ),
      ],
    );
  }
}

/// Tiles of all habit icons; the selected one is filled with [tint].
class HabitIconPicker extends StatelessWidget {
  const HabitIconPicker({
    super.key,
    required this.selected,
    required this.tint,
    required this.onSelected,
  });

  final HabitIcon selected;
  final HabitTint tint;
  final ValueChanged<HabitIcon> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tints = context.habitTints;
    return Wrap(
      children: [
        for (final icon in HabitIcon.values)
          _Option(
            label: icon.label,
            selected: icon == selected,
            onTap: () => onSelected(icon),
            child: Container(
              width: HabitIconTile.size,
              height: HabitIconTile.size,
              decoration: BoxDecoration(
                color: icon == selected
                    ? tints.of(tint)
                    : scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(AppRadius.s),
                border: icon == selected ? _selectedBorder(context) : null,
              ),
              child: Icon(
                AppIcons.habit(icon),
                size: AppIconSize.tile,
                color: icon == selected
                    ? tints.onTint
                    : scheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

Border _selectedBorder(BuildContext context) =>
    Border.all(color: Theme.of(context).colorScheme.onSurface, width: 2);

/// Tap target of one option, with [label] as the tooltip and for screen
/// readers.
class _Option extends StatelessWidget {
  const _Option({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.child,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: InkResponse(
          onTap: onTap,
          radius: AppLayout.minTapTarget / 2,
          child: SizedBox.square(
            dimension: AppLayout.minTapTarget,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
