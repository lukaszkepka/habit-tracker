/// Storage-agnostic record of a habit activity.
class HabitLog {
  const HabitLog({
    required this.id,
    required this.habitDefinitionId,
    required this.loggedAt,
    this.value,
    this.note,
  });

  final int id;
  final int habitDefinitionId;
  final DateTime loggedAt;

  /// Count for numeric goals, minutes for time goals, 1 (goal met) or
  /// 0 (goal not met) for yes/no goals.
  final int? value;
  final String? note;
}
