import '../core/domain/habit_definition.dart';
import '../core/domain/habit_progress.dart';

/// One row in the active habits list (UI-facing model).
class ActiveHabit {
  const ActiveHabit({
    required this.definition,
    required this.id,
    required this.name,
    required this.goalType,
    required this.goal,
    required this.lastRecordDate,
    required this.started,
  });

  factory ActiveHabit.fromDefinition(HabitDefinition habit) {
    return ActiveHabit(
      definition: habit,
      id: habit.id,
      name: habit.name,
      goalType: habit.goalType,
      goal: goalDescription(habit),
      lastRecordDate: habit.lastRecordedAt,
      started: habit.startDate,
    );
  }

  /// Needed to edit or delete the habit.
  final HabitDefinition definition;
  final int id;
  final String name;
  final GoalType goalType;

  /// Human readable goal, e.g. "30 minutes a day".
  final String goal;

  /// Null when nothing has been logged for this habit yet.
  final DateTime? lastRecordDate;
  final DateTime started;
}
