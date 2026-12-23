import 'package:flutter/material.dart';

import '../../core/domain/habit_progress.dart';
import '../../l10n/l10n.dart';
import '../theme/app_tokens.dart';
import '../theme/habit_colors.dart';
import 'progress_ring.dart';

/// A single day in the week view: short weekday name above a 36dp circle (inside
/// a 48dp target) with the day number, styled by the selected habit's
/// status. Today has its name in bold `primary`; days with logs show a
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

  String _statusLabel(AppLocalizations l10n) => switch (status) {
    DayStatus.reached => l10n.dayGoalReached,
    DayStatus.partial => l10n.dayPartOfGoal((fraction * 100).round()),
    DayStatus.missed => l10n.dayGoalMissed,
    DayStatus.scheduled => l10n.dayScheduled,
    DayStatus.none => l10n.dayNotScheduledLabel,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final weekday = l10n.weekday(date.weekday);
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
      '$weekday ${date.day}',
      if (isToday) l10n.dayToday,
      _statusLabel(l10n),
      if (hasLogs) l10n.dayHasLogs,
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
          // Seven names share the row, so they can't grow with the text size
          // as much as other texts.
          MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.3,
            child: Text(
              l10n.weekdayAbbreviation(date.weekday),
              maxLines: 1,
              softWrap: false,
              style: theme.textTheme.labelMedium?.copyWith(
                color: isToday ? scheme.primary : scheme.onSurfaceVariant,
                fontWeight: isToday ? FontWeight.w700 : null,
              ),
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
