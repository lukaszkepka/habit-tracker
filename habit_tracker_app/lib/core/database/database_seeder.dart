import '../domain/habit_definition.dart';
import '../domain/habits_repository.dart';
import '../logger.dart';

class _SeedLog {
  const _SeedLog(this.weekday, this.value);

  /// [DateTime.weekday] in the current week (1 = Monday).
  final int weekday;
  final int value;
}

class _SeedHabit {
  const _SeedHabit(this.definition, this.logs);

  final NewHabitDefinition definition;
  final List<_SeedLog> logs;
}

List<_SeedHabit> _seedHabits(DateTime startDate) => [
      // 3 logs this week, Wednesday skipped.
      _SeedHabit(
        NewHabitDefinition(
          name: 'Practice guitar',
          period: HabitPeriod.daily,
          goalType: GoalType.time,
          goalTarget: 30,
          startDate: startDate,
          notificationTimeMinutes: 18 * 60,
        ),
        const [_SeedLog(1, 30), _SeedLog(2, 30), _SeedLog(4, 30)],
      ),
      _SeedHabit(
        NewHabitDefinition(
          name: 'Train',
          period: HabitPeriod.daily,
          goalType: GoalType.numeric,
          goalTarget: 1,
          activeDays: const {2, 4},
          notificationDays: const {2, 4},
          startDate: startDate,
          notificationTimeMinutes: 7 * 60,
        ),
        const [_SeedLog(2, 1)],
      ),
      _SeedHabit(
        NewHabitDefinition(
          name: 'Read',
          period: HabitPeriod.weekly,
          goalType: GoalType.numeric,
          goalTarget: 100,
          goalUnit: 'pages',
          startDate: startDate,
          notificationTimeMinutes: 20 * 60,
        ),
        const [_SeedLog(1, 30), _SeedLog(3, 50)],
      ),
      // Two "yes" (stuck to it), one "no", Thursday skipped.
      _SeedHabit(
        NewHabitDefinition(
          name: 'Do not use social media',
          period: HabitPeriod.daily,
          goalType: GoalType.yesNo,
          goalTarget: 1,
          yesNoDo: false,
          startDate: startDate,
          notificationTimeMinutes: 21 * 60,
        ),
        const [_SeedLog(1, 1), _SeedLog(2, 1), _SeedLog(3, 0)],
      ),
    ];

/// Fills an empty database with sample habits and logs in the current week.
/// Does nothing when any habit already exists, so user data is never
/// overwritten on later startups.
Future<void> seedDatabase(HabitsRepository repository, {DateTime? now}) async {
  final existing = await repository.watchHabits().first;
  if (existing.isNotEmpty) {
    return;
  }

  final today = now ?? DateTime.now();
  final monday = DateTime(today.year, today.month, today.day - (today.weekday - 1));
  final seeds = _seedHabits(DateTime(monday.year, monday.month, monday.day - 14));

  mainLogger.info('Seeding database with ${seeds.length} sample habits');
  for (final seed in seeds) {
    final habit = await repository.createHabit(seed.definition);
    for (final log in seed.logs) {
      final at = DateTime(monday.year, monday.month, monday.day + log.weekday - 1, 12);
      await repository.addLog(habit.id, at: at, value: log.value);
    }
  }
}
