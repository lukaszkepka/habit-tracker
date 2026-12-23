import '../core/domain/habit_definition.dart';
import '../core/domain/habit_log.dart';
import '../core/domain/habit_progress.dart';

/// How many days ahead reminders are planned.
const _daysAhead = 14;

/// iOS keeps at most 64 pending notifications per app.
const _maxReminders = 60;

/// One notification to be sent for a habit.
class Reminder {
  const Reminder({required this.habit, required this.at});

  final HabitDefinition habit;
  final DateTime at;

  /// The same for the same habit and day, so planning again replaces the
  /// notification instead of adding another one.
  int get id {
    final day =
        DateTime.utc(at.year, at.month, at.day).millisecondsSinceEpoch ~/
        Duration.millisecondsPerDay;
    return habit.id * 1000 + day % 1000;
  }
}

/// Reminders to be sent after [from], soonest first (see "Notifications" in
/// docs/features/create_habit.md).
///
/// [logs] must contain the logs of the current week.
List<Reminder> planReminders({
  required List<HabitDefinition> habits,
  required List<HabitLog> logs,
  required DateTime from,
}) {
  final reminders = <Reminder>[];
  for (final habit in habits) {
    final minutes = habit.notificationTimeMinutes;
    if (minutes == null) continue;
    final weekdays = habit.period == HabitPeriod.daily
        ? habit.activeDays
        : habit.notificationDays;

    for (var i = 0; i < _daysAhead; i++) {
      final day = addDays(from, i);
      final at = DateTime(
        day.year,
        day.month,
        day.day,
        minutes ~/ 60,
        minutes % 60,
      );
      if (!at.isAfter(from) ||
          !weekdays.contains(day.weekday) ||
          !isInHabitRange(habit, day) ||
          _nothingLeftToLog(habit, day, logs)) {
        continue;
      }
      reminders.add(Reminder(habit: habit, at: at));
    }
  }
  reminders.sort((a, b) => a.at.compareTo(b.at));
  return reminders.take(_maxReminders).toList();
}

bool _nothingLeftToLog(
  HabitDefinition habit,
  DateTime day,
  List<HabitLog> logs,
) {
  final week = HabitWeek(
    habit: habit,
    weekStart: weekStartOf(day),
    logs: logs,
    today: day,
  );
  if (habit.period == HabitPeriod.weekly) {
    return week.progress.done >= week.progress.target;
  }
  final info = week.days[day.weekday - 1];
  // Any answer to a Yes/No habit counts, also "Not done".
  return habit.goalType == GoalType.yesNo
      ? info.hasLogs
      : info.total >= habit.goalTarget;
}
