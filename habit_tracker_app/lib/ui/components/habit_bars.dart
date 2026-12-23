import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/domain/habit_appearance.dart';
import '../theme/app_tokens.dart';
import '../theme/habit_tints.dart';
import 'habit_icon_tile.dart';

/// One bar of [HabitBars]: [value] 0..1 in the habit's [tint].
class HabitBarValue {
  const HabitBarValue({
    required this.value,
    required this.icon,
    required this.tint,
    this.selected = false,
  });

  final double value;
  final HabitIcon icon;
  final HabitTint tint;

  /// The bar and the icon glow in the habit's tint, and a light sweeps up the bar when it
  /// becomes selected.
  final bool selected;
}

/// Vertical progress bars, one per habit, each with the habit's icon tile
/// below. Always a single row: the icons and gaps shrink when there is no space
/// left. Values animate from their previous value unless motion is reduced.
class HabitBars extends StatelessWidget {
  const HabitBars({super.key, required this.bars});

  final List<HabitBarValue> bars;

  @override
  Widget build(BuildContext context) {
    if (bars.isEmpty) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, constraints) {
        final fullWidth =
            bars.length * HabitIconTile.smallSize +
            (bars.length - 1) * AppSpacing.s;
        final scale = math.min(1.0, constraints.maxWidth / fullWidth);
        final tileSize = HabitIconTile.smallSize * scale;
        return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            for (final (i, bar) in bars.indexed) ...[
              if (i > 0) SizedBox(width: AppSpacing.s * scale),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _Bar(
                    value: bar.value.clamp(0.0, 1.0),
                    width: math.min(_Bar.maxWidth, tileSize),
                    color: context.habitTints.of(bar.tint),
                    selected: bar.selected,
                  ),
                  const SizedBox(height: AppSpacing.s),
                  SizedBox.square(
                    dimension: tileSize,
                    child: FittedBox(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            HabitIconTile.smallRadius,
                          ),
                          boxShadow: [
                            if (bar.selected)
                              _glow(context.habitTints.of(bar.tint)),
                          ],
                        ),
                        child: HabitIconTile(
                          icon: bar.icon,
                          tint: bar.tint,
                          small: true,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Glow around the bar and the icon of the selected habit.
BoxShadow _glow(Color color) =>
    BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 8);

class _Bar extends StatefulWidget {
  const _Bar({
    required this.value,
    required this.width,
    required this.color,
    required this.selected,
  });

  static const double maxWidth = 12;
  static const double _height = 96;

  /// Half of the height of the light band, where the bar spans -1..1.
  static const double _bandExtent = 0.6;

  final double value;
  final double width;
  final Color color;
  final bool selected;

  @override
  State<_Bar> createState() => _BarState();
}

class _BarState extends State<_Bar> with SingleTickerProviderStateMixin {
  late final _shine = AnimationController(
    vsync: this,
    duration: AppMotion.shine,
  );

  @override
  void didUpdateWidget(_Bar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected == oldWidget.selected) return;
    if (widget.selected && !AppMotion.reduced(context)) {
      _shine.forward(from: 0);
    } else {
      _shine.reset();
    }
  }

  @override
  void dispose() {
    _shine.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(AppRadius.full);
    // The lighter one of the two, so the light always brightens the bar.
    final shineColor = scheme.brightness == Brightness.dark
        ? scheme.onSurface
        : scheme.surface;

    final bar = ClipRRect(
      borderRadius: radius,
      child: Container(
        width: widget.width,
        height: _Bar._height,
        color: scheme.surfaceContainerHighest,
        alignment: Alignment.bottomCenter,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: widget.value),
          duration: AppMotion.reduced(context)
              ? Duration.zero
              : AppMotion.medium,
          curve: AppMotion.curve,
          builder: (context, value, _) => Container(
            width: widget.width,
            height: _Bar._height * value,
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: radius,
            ),
          ),
        ),
      ),
    );

    return AnimatedBuilder(
      animation: _shine,
      child: bar,
      builder: (context, child) {
        // Center of the light band: below the bar at the start of the
        // animation, above it at the end, so it's invisible at rest.
        const reach = 1 + _Bar._bandExtent;
        final center =
            reach - 2 * reach * Curves.easeInOut.transform(_shine.value);
        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: [if (widget.selected) _glow(widget.color)],
          ),
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                begin: Alignment(0, center + _Bar._bandExtent),
                end: Alignment(0, center - _Bar._bandExtent),
                colors: [
                  shineColor.withValues(alpha: 0),
                  shineColor.withValues(alpha: 0.8),
                  shineColor.withValues(alpha: 0),
                ],
              ),
            ),
            child: child,
          ),
        );
      },
    );
  }
}
