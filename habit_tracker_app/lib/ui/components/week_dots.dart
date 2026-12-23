import 'package:flutter/material.dart';

import '../../core/domain/habit_progress.dart';
import '../theme/app_tokens.dart';
import '../theme/habit_colors.dart';

/// Seven 8px status dots (Monday to Sunday) for the bottom row of a
/// [HabitTile]. Decorative: the week view and ring carry the same info.
class WeekDots extends StatelessWidget {
  const WeekDots({super.key, required this.days});

  static const double _size = 8;

  final List<DayInfo> days;

  @override
  Widget build(BuildContext context) {
    final colors = context.habitColors;
    final variant = Theme.of(context).colorScheme.onSurfaceVariant;

    return ExcludeSemantics(
      child: Row(
        children: [
          for (final day in days) ...[
            Container(
              width: _size,
              height: _size,
              margin: const EdgeInsets.only(right: AppSpacing.xs),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: switch (day.status) {
                  DayStatus.reached => colors.habitDone,
                  DayStatus.partial => colors.habitPartial,
                  DayStatus.missed => colors.habitMissed,
                  DayStatus.scheduled => colors.habitScheduled,
                  DayStatus.none => colors.habitInactive,
                },
                border: day.status == DayStatus.scheduled
                    ? Border.all(color: variant, width: 1)
                    : null,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
