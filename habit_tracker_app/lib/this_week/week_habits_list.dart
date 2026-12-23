import 'package:flutter/material.dart';

import '../core/domain/habit_progress.dart';
import '../ui/components/habit_progress_indicator.dart';
import '../ui/components/habit_tile.dart';
import '../ui/components/week_dots.dart';
import '../ui/theme/app_tokens.dart';
import '../ui/theme/habit_tints.dart';

/// Habits active in a week with their goal and week result, as cards.
/// Tapping a card selects it.
class WeekHabitsList extends StatelessWidget {
  const WeekHabitsList({
    super.key,
    required this.weeks,
    required this.selectedHabitId,
    required this.onSelect,
    this.leading = const [],
  });

  final List<HabitWeek> weeks;
  final int? selectedHabitId;
  final ValueChanged<int> onSelect;

  /// Widgets scrolling together with the list, above the first card.
  final List<Widget> leading;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.l,
        0,
        AppSpacing.l,
        AppSpacing.xxl,
      ),
      children: [
        ...leading,
        for (final (i, week) in weeks.indexed) ...[
          if (i > 0) const SizedBox(height: AppSpacing.m),
          HabitTile(
            name: week.habit.name,
            goalType: week.habit.goalType,
            tint: HabitTint.forHabitId(week.habit.id),
            subtitle: goalDescription(week.habit),
            selected: week.habit.id == selectedHabitId,
            onTap: () => onSelect(week.habit.id),
            trailing: HabitProgressIndicator(progress: week.progress),
            bottom: WeekDots(days: week.days),
          ),
        ],
      ],
    );
  }
}
