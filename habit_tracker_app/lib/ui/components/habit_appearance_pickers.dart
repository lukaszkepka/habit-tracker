import 'package:flutter/material.dart';

import '../../core/domain/habit_appearance.dart';
import '../../l10n/l10n.dart';
import '../theme/app_icons.dart';
import '../theme/app_tokens.dart';
import '../theme/habit_tints.dart';
import 'habit_icon_tile.dart';

enum _Section { color, icon }

/// The current color and icon of a habit. Tapping one of them expands all its
/// options below; picking an option collapses them again.
class HabitAppearancePicker extends StatefulWidget {
  const HabitAppearancePicker({
    super.key,
    required this.tint,
    required this.icon,
    required this.onTintSelected,
    required this.onIconSelected,
  });

  final HabitTint tint;
  final HabitIcon icon;
  final ValueChanged<HabitTint> onTintSelected;
  final ValueChanged<HabitIcon> onIconSelected;

  @override
  State<HabitAppearancePicker> createState() => _HabitAppearancePickerState();
}

class _HabitAppearancePickerState extends State<HabitAppearancePicker> {
  /// Only one section is open at a time.
  _Section? _open;

  void _toggle(_Section section) =>
      setState(() => _open = _open == section ? null : section);

  void _close() => setState(() => _open = null);

  @override
  Widget build(BuildContext context) {
    final options = switch (_open) {
      null => null,
      _Section.color => HabitTintPicker(
        selected: widget.tint,
        onSelected: (tint) {
          widget.onTintSelected(tint);
          _close();
        },
      ),
      _Section.icon => HabitIconPicker(
        selected: widget.icon,
        tint: widget.tint,
        onSelected: (icon) {
          widget.onIconSelected(icon);
          _close();
        },
      ),
    };
    final expandable = SizedBox(
      width: double.infinity,
      child: options == null
          ? null
          : Padding(
              padding: const EdgeInsets.only(top: AppSpacing.m),
              child: options,
            ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: _CurrentValue(
                label: context.l10n.color,
                value: context.l10n.tint(widget.tint),
                expanded: _open == _Section.color,
                onTap: () => _toggle(_Section.color),
                leading: Container(
                  width: HabitTintPicker._swatchSize,
                  height: HabitTintPicker._swatchSize,
                  decoration: BoxDecoration(
                    color: context.habitTints.of(widget.tint),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: _CurrentValue(
                label: context.l10n.icon,
                value: context.l10n.habitIcon(widget.icon),
                expanded: _open == _Section.icon,
                onTap: () => _toggle(_Section.icon),
                leading: HabitIconTile(icon: widget.icon, tint: widget.tint),
              ),
            ),
          ],
        ),
        if (AppMotion.reduced(context))
          expandable
        else
          AnimatedSize(
            duration: AppMotion.medium,
            curve: AppMotion.curve,
            alignment: Alignment.topCenter,
            child: expandable,
          ),
      ],
    );
  }
}

/// Field with the selected value; tapping it shows or hides the options.
class _CurrentValue extends StatelessWidget {
  const _CurrentValue({
    required this.label,
    required this.value,
    required this.leading,
    required this.expanded,
    required this.onTap,
  });

  final String label;
  final String value;
  final Widget leading;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final radius = BorderRadius.circular(AppRadius.s);
    return Semantics(
      button: true,
      expanded: expanded,
      child: Material(
        color: scheme.surfaceContainerHigh,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.m),
            child: Row(
              children: [
                // Same size for both fields, so that they are equally high.
                SizedBox.square(
                  dimension: HabitIconTile.size,
                  child: Center(child: leading),
                ),
                const SizedBox(width: AppSpacing.s),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedRotation(
                  turns: expanded ? 0.5 : 0,
                  duration: AppMotion.reduced(context)
                      ? Duration.zero
                      : AppMotion.medium,
                  curve: AppMotion.curve,
                  child: Icon(AppIcons.expand, color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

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
            label: context.l10n.tint(tint),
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
            label: context.l10n.habitIcon(icon),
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
