import 'package:flutter/material.dart';

import '../../core/domain/habit_appearance.dart';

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

  static IconData habit(HabitIcon icon) => switch (icon) {
    HabitIcon.check => Icons.task_alt_rounded,
    HabitIcon.number => Icons.tag_rounded,
    HabitIcon.timer => Icons.timer_outlined,
    HabitIcon.book => Icons.menu_book_outlined,
    HabitIcon.write => Icons.edit_note_rounded,
    HabitIcon.study => Icons.school_outlined,
    HabitIcon.language => Icons.translate_rounded,
    HabitIcon.code => Icons.code_rounded,
    HabitIcon.music => Icons.music_note_outlined,
    HabitIcon.art => Icons.palette_outlined,
    HabitIcon.dumbbell => Icons.fitness_center_rounded,
    HabitIcon.run => Icons.directions_run_rounded,
    HabitIcon.walk => Icons.directions_walk_rounded,
    HabitIcon.bike => Icons.directions_bike_rounded,
    HabitIcon.swim => Icons.pool_rounded,
    HabitIcon.meditation => Icons.self_improvement_rounded,
    HabitIcon.sleep => Icons.bedtime_outlined,
    HabitIcon.water => Icons.water_drop_outlined,
    HabitIcon.food => Icons.restaurant_rounded,
    HabitIcon.coffee => Icons.coffee_outlined,
    HabitIcon.medication => Icons.medication_outlined,
    HabitIcon.heart => Icons.favorite_border_rounded,
    HabitIcon.noSmoking => Icons.smoke_free_rounded,
    HabitIcon.noPhone => Icons.phonelink_erase_rounded,
    HabitIcon.cleaning => Icons.cleaning_services_outlined,
    HabitIcon.plant => Icons.local_florist_outlined,
    HabitIcon.pet => Icons.pets_rounded,
    HabitIcon.people => Icons.people_outline_rounded,
    HabitIcon.work => Icons.work_outline_rounded,
    HabitIcon.money => Icons.savings_outlined,
  };
}
