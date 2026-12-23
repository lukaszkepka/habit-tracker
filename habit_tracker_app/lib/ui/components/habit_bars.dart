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
  });

  final double value;
  final HabitIcon icon;
  final HabitTint tint;
}

/// Vertical progress bars, one per habit, each with the habit's icon tile
/// below. Wraps to the next row when there is no space left. Values animate
/// from their previous value unless motion is reduced.
class HabitBars extends StatelessWidget {
  const HabitBars({super.key, required this.bars});

  final List<HabitBarValue> bars;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: AppSpacing.s,
      runSpacing: AppSpacing.l,
      children: [
        for (final bar in bars)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Bar(
                value: bar.value.clamp(0.0, 1.0),
                color: context.habitTints.of(bar.tint),
              ),
              const SizedBox(height: AppSpacing.s),
              HabitIconTile(icon: bar.icon, tint: bar.tint, small: true),
            ],
          ),
      ],
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.value, required this.color});

  static const double _width = 12;
  static const double _height = 96;

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.full);

    return ClipRRect(
      borderRadius: radius,
      child: Container(
        width: _width,
        height: _height,
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        alignment: Alignment.bottomCenter,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: value),
          duration: AppMotion.reduced(context)
              ? Duration.zero
              : AppMotion.medium,
          curve: AppMotion.curve,
          builder: (context, value, _) => Container(
            width: _width,
            height: _height * value,
            decoration: BoxDecoration(color: color, borderRadius: radius),
          ),
        ),
      ),
    );
  }
}
