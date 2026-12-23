import '../core/domain/habit_appearance.dart';
import '../core/domain/habit_definition.dart';
import '../core/domain/habit_progress.dart';

/// One row in the active habits list (UI-facing model).
class ActiveHabit {
  const ActiveHabit({
    required this.definition,
    required this.id,
    required this.name,
    required this.icon,
    required this.tint,
    required this.goal,
    required this.lastRecordDate,
    required this.started,
  });

  factory ActiveHabit.fromDefinition(HabitDefinition habit) {
    return ActiveHabit(
      definition: habit,
      id: habit.id,
      name: habit.name,
      icon: habit.icon,
      tint: habit.tint,
      goal: goalDescription(habit),
      lastRecordDate: habit.lastRecordedAt,
      started: habit.startDate,
    );
  }

  /// Needed to edit or delete the habit.
  final HabitDefinition definition;
  final int id;
  final String name;
  final HabitIcon icon;
  final HabitTint tint;

  /// Human readable goal, e.g. "30 minutes a day".
  final String goal;

  /// Null when nothing has been logged for this habit yet.
  final DateTime? lastRecordDate;
  final DateTime started;
}
