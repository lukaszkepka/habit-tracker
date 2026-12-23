import 'package:flutter/material.dart';

import '../../core/domain/habit_definition.dart';

/// Icons per concept (docs/ui_system/ui_system_modern.md). Outlined by
/// default, rounded filled for the selected/active state.
abstract final class AppIcons {
  static const thisWeek = Icons.calendar_view_week_outlined;
  static const thisWeekSelected = Icons.calendar_view_week_rounded;
  static const habits = Icons.checklist_outlined;
  static const habitsSelected = Icons.checklist_rounded;
  static const record = Icons.add_task_outlined;
  static const recordSelected = Icons.add_task_rounded;
  static const history = Icons.history_outlined;
  static const historySelected = Icons.history_rounded;
  static const settings = Icons.settings_outlined;

  static const add = Icons.add_rounded;
  static const done = Icons.check_circle_rounded;
  static const check = Icons.check_rounded;
  static const missed = Icons.cancel_rounded;
  static const scheduled = Icons.radio_button_unchecked_rounded;
  static const error = Icons.error_outline_rounded;
  static const expand = Icons.expand_more_rounded;
  static const edit = Icons.edit_outlined;
  static const delete = Icons.delete_outline_rounded;
  static const more = Icons.more_vert_rounded;
  static const date = Icons.calendar_today_outlined;
  static const time = Icons.schedule_outlined;
  static const clear = Icons.clear_rounded;

  static IconData goalType(GoalType type) => switch (type) {
    GoalType.yesNo => Icons.task_alt_rounded,
    GoalType.numeric => Icons.tag_rounded,
    GoalType.time => Icons.timer_outlined,
  };
}
