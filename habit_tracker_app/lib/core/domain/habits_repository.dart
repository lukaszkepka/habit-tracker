import 'habit_definition.dart';
import 'habit_log.dart';

/// Storage abstraction for habits and their logs. The app depends only on
/// this interface; implementations (drift, remote API, ...) live elsewhere.
abstract interface class HabitsRepository {
  Stream<List<HabitDefinition>> watchHabits();
  Future<HabitDefinition?> getHabit(int id);
  Future<HabitDefinition> createHabit(NewHabitDefinition habit);
  Future<void> updateHabit(HabitDefinition habit);

  /// Also deletes the habit's logs.
  Future<void> deleteHabit(int id);

  /// Persists the order of habits as given by [orderedIds].
  Future<void> reorderHabits(List<int> orderedIds);

  Stream<List<HabitLog>> watchLogs(int habitId);

  /// Logs of all habits with [from] <= loggedAt < [to], oldest first.
  Stream<List<HabitLog>> watchLogsBetween(DateTime from, DateTime to);
  Future<HabitLog> addLog(
    int habitId, {
    DateTime? at,
    int? value,
    String? note,
  });

  /// Like [addLog], but first removes the habit's other logs from the
  /// calendar day of [at]. Used for yes/no goals (one answer per day).
  Future<RecordedLog> replaceDayLogs(
    int habitId, {
    required DateTime at,
    int? value,
    String? note,
  });

  /// Removes the recorded log and restores the logs it replaced.
  Future<void> undoRecordedLog(RecordedLog recorded);
  Future<void> deleteLog(int logId);
}
