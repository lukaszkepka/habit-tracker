import 'package:flutter/widgets.dart';

import '../core/domain/habit_appearance.dart';
import '../core/domain/habit_definition.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nContext on BuildContext {
  /// Texts in the language of the app.
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension HabitTexts on AppLocalizations {
  /// [weekday] as in [DateTime.weekday], e.g. "Monday".
  String weekday(int weekday) => weekdayName('$weekday');

  /// [weekday] as in [DateTime.weekday], e.g. "Mon".
  String weekdayAbbreviation(int weekday) => weekdayShort('$weekday');

  String tint(HabitTint tint) => tintName(tint.name);

  String habitIcon(HabitIcon icon) => iconName(icon.name);

  /// Human readable goal, e.g. "30 minutes a day", "3 times a week",
  /// "Once daily on Tue, Thu".
  String goalDescription(HabitDefinition habit) {
    final allDays = habit.activeDays.length == allWeekdays.length;
    final days = (habit.activeDays.toList()..sort())
        .map(weekdayAbbreviation)
        .join(', ');

    if (habit.goalType == GoalType.yesNo) {
      final action = habit.yesNoDo ? goalDo : goalAvoid;
      return allDays ? goalYesNoDaily(action) : goalYesNoOnDays(action, days);
    }

    final target = habit.goalTarget;
    final unit = habit.goalUnit ?? '';
    final amount = habit.goalType == GoalType.time
        ? goalMinutes(target)
        : unit.isNotEmpty
        ? '$target $unit'
        : goalTimes(target);
    if (habit.period == HabitPeriod.weekly) return goalPerWeek(amount);
    return allDays ? goalPerDay(amount) : goalOnDays(amount, days);
  }
}
