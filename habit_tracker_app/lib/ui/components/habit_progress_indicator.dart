import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/domain/habit_progress.dart';
import '../../l10n/l10n.dart';
import '../theme/app_icons.dart';
import '../theme/app_tokens.dart';
import '../theme/habit_colors.dart';
import 'progress_ring.dart';

/// Progress of the current period as a 44dp ring: full with a check when the
/// goal is reached, a cross when it was missed, otherwise an arc with the
/// fraction (or percent) inside. Pulses with a light haptic when the goal
/// gets reached.
class HabitProgressIndicator extends StatefulWidget {
  const HabitProgressIndicator({super.key, required this.progress});

  static const double size = 44;
  static const double _stroke = 5;

  final WeekProgress progress;

  @override
  State<HabitProgressIndicator> createState() => _HabitProgressIndicatorState();
}

bool _isReached(WeekProgress p) =>
    p.outcome == WeekOutcome.success ||
    (p.outcome == WeekOutcome.inProgress && p.target > 0 && p.done >= p.target);

class _HabitProgressIndicatorState extends State<HabitProgressIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    // Not created lazily: the first use could then be in dispose().
    _pulse = AnimationController(vsync: this, duration: AppMotion.medium);
  }

  @override
  void didUpdateWidget(HabitProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isReached(oldWidget.progress) && _isReached(widget.progress)) {
      HapticFeedback.lightImpact();
      if (!AppMotion.reduced(context)) {
        _pulse.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.habitColors;
    final progress = widget.progress;
    final l10n = context.l10n;

    if (progress.outcome == WeekOutcome.failure) {
      return Semantics(
        label: l10n.weekGoalMissed(progress.done, progress.target),
        child: Icon(
          AppIcons.missed,
          size: HabitProgressIndicator.size,
          color: colors.habitMissed,
        ),
      );
    }

    if (_isReached(progress)) {
      return Semantics(
        label: l10n.weekGoalReached(progress.done, progress.target),
        excludeSemantics: true,
        child: ScaleTransition(
          // 1 → 1.15 → 1
          scale: TweenSequence([
            TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.15), weight: 1),
            TweenSequenceItem(tween: Tween(begin: 1.15, end: 1.0), weight: 1),
          ]).animate(CurvedAnimation(parent: _pulse, curve: AppMotion.curve)),
          child: ProgressRing.single(
            value: 1,
            color: colors.habitDone,
            size: HabitProgressIndicator.size,
            strokeWidth: HabitProgressIndicator._stroke,
            child: Icon(
              AppIcons.check,
              size: AppIconSize.tile,
              color: colors.habitDone,
            ),
          ),
        ),
      );
    }

    // Short fractions fit inside the ring; otherwise show a percentage.
    final fraction = '${progress.done}/${progress.target}';
    final inner = fraction.length <= 4
        ? fraction
        : '${(progress.fraction * 100).round()}%';

    return Semantics(
      label: l10n.weekInProgress(progress.done, progress.target),
      excludeSemantics: true,
      child: ProgressRing.single(
        value: progress.done == 0 ? 0 : progress.fraction,
        color: theme.colorScheme.primary,
        size: HabitProgressIndicator.size,
        strokeWidth: HabitProgressIndicator._stroke,
        child: Padding(
          padding: const EdgeInsets.all(HabitProgressIndicator._stroke + 2),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              inner,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
