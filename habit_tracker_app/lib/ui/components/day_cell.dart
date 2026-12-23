import 'package:flutter/material.dart';

import '../../core/domain/habit_progress.dart';
import '../theme/app_tokens.dart';
import '../theme/habit_colors.dart';
import 'progress_ring.dart';

const _weekdayNames = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

/// A single day in the week view: weekday letter above a 36dp circle (inside
/// a 48dp target) with the day number, styled by the selected habit's
/// status. Today has its letter in bold `primary`; days with logs show a
/// small `primary` dot below the circle.
class DayCell extends StatelessWidget {
  const DayCell({
    super.key,
    required this.date,
    required this.isToday,
    this.status = DayStatus.none,
    this.fraction = 0,
    this.hasLogs = false,
  });

  static const double _circle = 36;
  static const double _dot = 4;

  final DateTime date;
  final bool isToday;
  final DayStatus status;

  /// Share of the daily goal logged; drawn as an arc for [DayStatus.partial].
  final double fraction;
  final bool hasLogs;

  String get _statusLabel => switch (status) {
    DayStatus.reached => 'goal reached',
    DayStatus.partial => '${(fraction * 100).round()}% of goal',
    DayStatus.missed => 'goal missed',
    DayStatus.scheduled => 'scheduled',
    DayStatus.none => 'not scheduled',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.habitColors;

    final (fill, content) = switch (status) {
      DayStatus.reached => (colors.habitDone, colors.onHabitStatus),
      DayStatus.partial => (Colors.transparent, scheme.onSurface),
      DayStatus.missed => (
        colors.habitMissed.withValues(alpha: 0.2),
        colors.habitMissed,
      ),
      DayStatus.scheduled => (Colors.transparent, scheme.onSurface),
      DayStatus.none => (
        Colors.transparent,
        scheme.onSurfaceVariant.withValues(alpha: 0.5),
      ),
    };

    final label = [
      '${_weekdayNames[date.weekday - 1]} ${date.day}',
      if (isToday) 'today',
      _statusLabel,
      if (hasLogs) 'has logs',
    ].join(', ');

    final number = FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        '${date.day}',
        style: theme.textTheme.labelLarge?.copyWith(color: content),
      ),
    );

    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _weekdayNames[date.weekday - 1][0],
            style: theme.textTheme.labelMedium?.copyWith(
              color: isToday ? scheme.primary : scheme.onSurfaceVariant,
              fontWeight: isToday ? FontWeight.w700 : null,
            ),
          ),
          SizedBox(
            height: AppLayout.minTapTarget,
            child: Center(
              child: AnimatedContainer(
                duration: AppMotion.reduced(context)
                    ? Duration.zero
                    : AppMotion.medium,
                curve: AppMotion.curve,
                width: _circle,
                height: _circle,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: fill,
                  border: status == DayStatus.scheduled
                      ? Border.all(color: scheme.onSurfaceVariant, width: 1.5)
                      : null,
                ),
                child: status == DayStatus.partial
                    ? ProgressRing.single(
                        value: fraction,
                        color: colors.habitPartial,
                        size: _circle,
                        strokeWidth: 2,
                        showTrack: false,
                        child: number,
                      )
                    : Center(child: number),
              ),
            ),
          ),
          Container(
            width: _dot,
            height: _dot,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: hasLogs ? scheme.primary : Colors.transparent,
            ),
          ),
        ],
      ),
    );
  }
}
