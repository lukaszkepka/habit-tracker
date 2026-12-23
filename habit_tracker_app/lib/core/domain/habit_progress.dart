import 'habit_definition.dart';
import 'habit_log.dart';

/// Short weekday names indexed by [DateTime.weekday] - 1.
const weekdayAbbreviations = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Adds calendar days (DST-safe, unlike adding a [Duration]).
DateTime addDays(DateTime d, int days) =>
    DateTime(d.year, d.month, d.day + days);

/// Monday of the week containing [d].
DateTime weekStartOf(DateTime d) =>
    DateTime(d.year, d.month, d.day - (d.weekday - 1));

/// Whether the habit's start/end range overlaps the week starting [weekStart].
bool isActiveInWeek(HabitDefinition habit, DateTime weekStart) {
  final weekEnd = addDays(weekStart, 6);
  if (dateOnly(habit.startDate).isAfter(weekEnd)) return false;
  final end = habit.endDate;
  return end == null || !dateOnly(end).isBefore(weekStart);
}

/// Whether [day] is between the habit's start and end date (inclusive).
bool isInHabitRange(HabitDefinition habit, DateTime day) {
  if (day.isBefore(dateOnly(habit.startDate))) return false;
  final end = habit.endDate;
  return end == null || !day.isAfter(dateOnly(end));
}

/// Whether [day] counts towards the goal of a daily habit.
bool isScheduledDay(HabitDefinition habit, DateTime day) =>
    habit.period == HabitPeriod.daily &&
    habit.activeDays.contains(day.weekday) &&
    isInHabitRange(habit, day);

enum DayStatus {
  /// Not a scheduled day (weekly habit, unselected weekday, outside range).
  none,
  reached,

  /// Scheduled day in the past with the goal not reached.
  missed,

  /// Scheduled day, today or later, with some progress but the goal not
  /// reached yet.
  partial,

  /// Scheduled day, today or later, with nothing logged yet.
  scheduled,
}

class DayInfo {
  const DayInfo({
    required this.date,
    required this.status,
    required this.hasLogs,
    this.total = 0,
    this.fraction = 0,
  });

  final DateTime date;
  final DayStatus status;
  final bool hasLogs;

  /// Sum of the values logged on this day.
  final int total;

  /// Share of the daily goal logged on this day, 0..1.
  final double fraction;
}

enum WeekOutcome { success, failure, inProgress }

class WeekProgress {
  const WeekProgress({
    required this.outcome,
    required this.done,
    required this.target,
  });

  final WeekOutcome outcome;

  /// Daily habits: reached days. Weekly habits: summed logged value.
  final int done;

  /// Daily habits: scheduled days. Weekly habits: the goal target.
  final int target;

  double get fraction =>
      target == 0 ? 1 : (done / target).clamp(0, 1).toDouble();
}

/// Evaluation of one habit in one week.
class HabitWeek {
  factory HabitWeek({
    required HabitDefinition habit,
    required DateTime weekStart,
    required List<HabitLog> logs,
    required DateTime today,
  }) {
    final todayDate = dateOnly(today);
    final totals = List.filled(7, 0);
    final hasLogs = List.filled(7, false);
    for (final log in logs) {
      if (log.habitDefinitionId != habit.id) continue;
      // Rounded, as a day can have 23 or 25 hours around DST changes.
      final index =
          (dateOnly(log.loggedAt).difference(weekStart).inHours + 12) ~/ 24;
      if (index < 0 || index > 6) continue;
      hasLogs[index] = true;
      totals[index] += log.value ?? 1;
    }

    final days = <DayInfo>[];
    var scheduledCount = 0;
    var reachedCount = 0;
    var weekTotal = 0;
    for (var i = 0; i < 7; i++) {
      final day = addDays(weekStart, i);
      if (isInHabitRange(habit, day)) weekTotal += totals[i];
      var status = DayStatus.none;
      if (isScheduledDay(habit, day)) {
        scheduledCount++;
        if (totals[i] >= habit.goalTarget) {
          reachedCount++;
          status = DayStatus.reached;
        } else {
          status = day.isBefore(todayDate)
              ? DayStatus.missed
              : totals[i] > 0
              ? DayStatus.partial
              : DayStatus.scheduled;
        }
      }
      days.add(
        DayInfo(
          date: day,
          status: status,
          hasLogs: hasLogs[i],
          total: totals[i],
          fraction: habit.goalTarget <= 0
              ? 1
              : (totals[i] / habit.goalTarget).clamp(0, 1).toDouble(),
        ),
      );
    }

    final daily = habit.period == HabitPeriod.daily;
    final done = daily ? reachedCount : weekTotal;
    final target = daily ? scheduledCount : habit.goalTarget;
    final isPast = addDays(weekStart, 6).isBefore(todayDate);
    final outcome = !isPast
        ? WeekOutcome.inProgress
        : done >= target
        ? WeekOutcome.success
        : WeekOutcome.failure;

    return HabitWeek._(
      habit,
      days,
      WeekProgress(outcome: outcome, done: done, target: target),
    );
  }

  HabitWeek._(this.habit, this.days, this.progress);

  final HabitDefinition habit;

  /// Monday to Sunday.
  final List<DayInfo> days;
  final WeekProgress progress;
}

/// Human readable goal, e.g. "30 minutes a day", "3 times a week",
/// "Once daily on Tue, Thu".
String goalDescription(HabitDefinition habit) {
  final target = habit.goalTarget;
  final amount = switch (habit.goalType) {
    GoalType.yesNo => habit.yesNoDo ? 'Do' : "Don't do",
    GoalType.time => '$target minutes',
    GoalType.numeric when habit.goalUnit?.isNotEmpty ?? false =>
      '$target ${habit.goalUnit}',
    GoalType.numeric => target == 1 ? 'Once' : '$target times',
  };

  if (habit.period == HabitPeriod.weekly) return '$amount a week';

  final allDays = habit.activeDays.length == allWeekdays.length;
  if (habit.goalType == GoalType.yesNo) {
    return allDays
        ? '$amount daily'
        : '$amount daily on ${_formatDays(habit.activeDays)}';
  }
  return allDays
      ? '$amount a day'
      : '$amount daily on ${_formatDays(habit.activeDays)}';
}

String _formatDays(Set<int> days) =>
    (days.toList()..sort()).map((d) => weekdayAbbreviations[d - 1]).join(', ');
