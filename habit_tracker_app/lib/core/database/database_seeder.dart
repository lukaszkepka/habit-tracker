import '../domain/habit_appearance.dart';
import '../domain/habit_definition.dart';
import '../domain/habits_repository.dart';
import '../logger.dart';

/// Number of past weeks filled with logs.
const _historyWeeks = 2;

class _SeedLog {
  const _SeedLog(this.weekday, this.value, {this.weeksAgo = 0});

  /// [DateTime.weekday] (1 = Monday) in the week given by [weeksAgo].
  final int weekday;
  final int value;

  /// 0 = current week. Habits start [_historyWeeks] weeks ago.
  final int weeksAgo;
}

class _SeedHabit {
  const _SeedHabit(this.definition, this.logs);

  final NewHabitDefinition definition;
  final List<_SeedLog> logs;
}

List<_SeedHabit> _seedHabits(DateTime startDate) => [
  // Two weeks ago: all days reached, one in two sessions. Last week: Saturday
  // too short, Sunday skipped. This week: Wednesday skipped.
  _SeedHabit(
    NewHabitDefinition(
      name: 'Practice guitar',
      tint: HabitTint.amber,
      icon: HabitIcon.music,
      period: HabitPeriod.daily,
      goalType: GoalType.time,
      goalTarget: 30,
      startDate: startDate,
      notificationTimeMinutes: 18 * 60,
    ),
    const [
      _SeedLog(1, 30, weeksAgo: 2),
      _SeedLog(2, 30, weeksAgo: 2),
      _SeedLog(3, 15, weeksAgo: 2),
      _SeedLog(3, 20, weeksAgo: 2),
      _SeedLog(4, 30, weeksAgo: 2),
      _SeedLog(5, 40, weeksAgo: 2),
      _SeedLog(6, 60, weeksAgo: 2),
      _SeedLog(7, 30, weeksAgo: 2),
      _SeedLog(1, 30, weeksAgo: 1),
      _SeedLog(2, 35, weeksAgo: 1),
      _SeedLog(3, 30, weeksAgo: 1),
      _SeedLog(4, 45, weeksAgo: 1),
      _SeedLog(5, 30, weeksAgo: 1),
      _SeedLog(6, 15, weeksAgo: 1),
      _SeedLog(1, 30),
      _SeedLog(2, 30),
      _SeedLog(4, 30),
    ],
  ),
  // Two weeks ago: both days reached. Last week: Thursday skipped.
  _SeedHabit(
    NewHabitDefinition(
      name: 'Train',
      tint: HabitTint.coral,
      icon: HabitIcon.dumbbell,
      period: HabitPeriod.daily,
      goalType: GoalType.numeric,
      goalTarget: 1,
      activeDays: const {2, 4},
      notificationDays: const {2, 4},
      startDate: startDate,
      notificationTimeMinutes: 7 * 60,
    ),
    const [
      _SeedLog(2, 1, weeksAgo: 2),
      _SeedLog(4, 1, weeksAgo: 2),
      _SeedLog(2, 1, weeksAgo: 1),
      _SeedLog(2, 1),
    ],
  ),
  // Two weeks ago: 110 pages, goal reached. Last week: 65 pages, not reached.
  _SeedHabit(
    NewHabitDefinition(
      name: 'Read',
      tint: HabitTint.violet,
      icon: HabitIcon.book,
      period: HabitPeriod.weekly,
      goalType: GoalType.numeric,
      goalTarget: 100,
      goalUnit: 'pages',
      startDate: startDate,
      notificationTimeMinutes: 20 * 60,
    ),
    const [
      _SeedLog(1, 40, weeksAgo: 2),
      _SeedLog(4, 25, weeksAgo: 2),
      _SeedLog(7, 45, weeksAgo: 2),
      _SeedLog(2, 25, weeksAgo: 1),
      _SeedLog(5, 40, weeksAgo: 1),
      _SeedLog(1, 30),
      _SeedLog(3, 50),
    ],
  ),
  // 1 = "yes" (stuck to it), 0 = "no". Two weeks ago: all "yes". Last week:
  // "no" on Friday, Sunday skipped. This week: "no" on Wednesday.
  _SeedHabit(
    NewHabitDefinition(
      name: 'Do not use social media',
      tint: HabitTint.blue,
      icon: HabitIcon.noPhone,
      period: HabitPeriod.daily,
      goalType: GoalType.yesNo,
      goalTarget: 1,
      yesNoDo: false,
      startDate: startDate,
      notificationTimeMinutes: 21 * 60,
    ),
    const [
      _SeedLog(1, 1, weeksAgo: 2),
      _SeedLog(2, 1, weeksAgo: 2),
      _SeedLog(3, 1, weeksAgo: 2),
      _SeedLog(4, 1, weeksAgo: 2),
      _SeedLog(5, 1, weeksAgo: 2),
      _SeedLog(6, 1, weeksAgo: 2),
      _SeedLog(7, 1, weeksAgo: 2),
      _SeedLog(1, 1, weeksAgo: 1),
      _SeedLog(2, 1, weeksAgo: 1),
      _SeedLog(3, 1, weeksAgo: 1),
      _SeedLog(4, 1, weeksAgo: 1),
      _SeedLog(5, 0, weeksAgo: 1),
      _SeedLog(6, 1, weeksAgo: 1),
      _SeedLog(1, 1),
      _SeedLog(2, 1),
      _SeedLog(3, 0),
    ],
  ),
];

/// Fills an empty database with sample habits and logs in the current
/// week and the [_historyWeeks] weeks before it.
/// Does nothing when any habit already exists, so user data is never
/// overwritten on later startups.
Future<void> seedDatabase(HabitsRepository repository, {DateTime? now}) async {
  final existing = await repository.watchHabits().first;
  if (existing.isNotEmpty) {
    return;
  }

  final today = now ?? DateTime.now();
  final monday = DateTime(
    today.year,
    today.month,
    today.day - (today.weekday - 1),
  );
  final seeds = _seedHabits(
    DateTime(monday.year, monday.month, monday.day - 7 * _historyWeeks),
  );

  mainLogger.info('Seeding database with ${seeds.length} sample habits');
  for (final seed in seeds) {
    final habit = await repository.createHabit(seed.definition);
    for (final log in seed.logs) {
      final at = DateTime(
        monday.year,
        monday.month,
        monday.day - 7 * log.weeksAgo + log.weekday - 1,
        12,
      );
      await repository.addLog(habit.id, at: at, value: log.value);
    }
  }
}
