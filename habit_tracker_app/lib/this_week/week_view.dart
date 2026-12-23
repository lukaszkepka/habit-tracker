import 'package:flutter/material.dart';

import '../core/domain/habit_progress.dart';
import '../ui/components/day_cell.dart';
import '../ui/theme/app_tokens.dart';

/// 7 day cells (Monday to Sunday), styled by the status of the selected
/// habit. Today's letter is highlighted; days with logs are dotted.
class WeekView extends StatelessWidget {
  const WeekView({
    super.key,
    required this.weekStart,
    required this.today,
    this.days,
  });

  final DateTime weekStart;
  final DateTime today;

  /// Status of the selected habit; null when no habit is selected.
  final List<DayInfo>? days;

  @override
  Widget build(BuildContext context) {
    final todayDate = dateOnly(today);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < 7; i++) ...[
          if (i > 0) const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: DayCell(
              date: addDays(weekStart, i),
              isToday: addDays(weekStart, i) == todayDate,
              status: days?[i].status ?? DayStatus.none,
              fraction: days?[i].fraction ?? 0,
              hasLogs: days?[i].hasLogs ?? false,
            ),
          ),
        ],
      ],
    );
  }
}
