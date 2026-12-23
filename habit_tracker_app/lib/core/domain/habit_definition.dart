import 'habit_appearance.dart';

/// Period in which logged activities are evaluated against the goal.
enum HabitPeriod { daily, weekly }

/// How a period is classified as successful.
enum GoalType {
  /// Done / not done. Daily period only.
  yesNo,

  /// Reach [HabitDefinition.goalTarget] (optionally in [HabitDefinition.goalUnit]).
  numeric,

  /// Spend [HabitDefinition.goalTarget] minutes.
  time,
}

/// Days of the week as [DateTime.weekday] values (1 = Monday ... 7 = Sunday).
const allWeekdays = {1, 2, 3, 4, 5, 6, 7};

/// Storage-agnostic habit definition.
class HabitDefinition {
  const HabitDefinition({
    required this.id,
    required this.name,
    required this.description,
    required this.period,
    required this.goalType,
    required this.goalTarget,
    required this.tint,
    required this.icon,
    required this.startDate,
    this.goalUnit,
    this.yesNoDo = true,
    this.activeDays = allWeekdays,
    this.notificationDays = allWeekdays,
    this.endDate,
    this.notificationTimeMinutes,
    this.sortOrder = 0,
    this.lastRecordedAt,
  });

  final int id;
  final String name;
  final String description;
  final HabitPeriod period;
  final GoalType goalType;
  final HabitTint tint;
  final HabitIcon icon;

  /// Count for [GoalType.numeric], minutes for [GoalType.time], 1 for
  /// [GoalType.yesNo]. Logged values within a period are summed against it.
  final int goalTarget;

  /// Optional unit for [GoalType.numeric], e.g. "pages".
  final String? goalUnit;

  /// For [GoalType.yesNo]: true = "do it", false = "don't do it".
  final bool yesNoDo;

  /// Weekdays a [HabitPeriod.daily] habit applies to; ignored for weekly.
  final Set<int> activeDays;

  /// Weekdays to send reminders on. Equals [activeDays] for daily habits.
  final Set<int> notificationDays;

  final DateTime startDate;
  final DateTime? endDate;

  /// Minutes since midnight; null = no reminder.
  final int? notificationTimeMinutes;
  final int sortOrder;

  /// Time of the most recent log; null when nothing was logged yet.
  final DateTime? lastRecordedAt;
}

/// Data needed to create a habit; the id is assigned by the storage.
class NewHabitDefinition {
  const NewHabitDefinition({
    required this.name,
    required this.period,
    required this.goalType,
    required this.goalTarget,
    required this.tint,
    required this.icon,
    this.description = '',
    this.goalUnit,
    this.yesNoDo = true,
    this.activeDays = allWeekdays,
    this.notificationDays = allWeekdays,
    this.startDate,
    this.endDate,
    this.notificationTimeMinutes,
  });

  final String name;
  final String description;
  final HabitPeriod period;
  final GoalType goalType;
  final HabitTint tint;
  final HabitIcon icon;
  final int goalTarget;
  final String? goalUnit;
  final bool yesNoDo;
  final Set<int> activeDays;
  final Set<int> notificationDays;
  final DateTime? startDate;
  final DateTime? endDate;
  final int? notificationTimeMinutes;
}
