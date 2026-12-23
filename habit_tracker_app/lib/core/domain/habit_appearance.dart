import 'habit_definition.dart';

/// Color of a habit. Stored by name, so don't rename the values. Their labels
/// are in lib/l10n. New habits get the first unused one, so neighbours should
/// be easy to tell apart.
enum HabitTint {
  teal,
  amber,
  coral,
  violet,
  blue,
  pink,
  green,
  brown,
  cyan,
  orange,
  indigo,
  lime,
  magenta,
  slate,
  yellow,
  crimson,
  forest,
  navy,
  plum,
  olive;

  /// Color preselected for a new habit when the other habits use [used]: the
  /// first unused one, or the first of the least used ones if there is none.
  static HabitTint preselected(Iterable<HabitTint> used) {
    final counts = {for (final tint in values) tint: 0};
    for (final tint in used) {
      counts[tint] = counts[tint]! + 1;
    }
    return values.reduce((a, b) => counts[b]! < counts[a]! ? b : a);
  }
}

/// Icon of a habit. Stored by name, so don't rename the values. Their labels
/// are in lib/l10n.
enum HabitIcon {
  check,
  number,
  timer,
  book,
  write,
  study,
  language,
  code,
  music,
  art,
  dumbbell,
  run,
  walk,
  bike,
  swim,
  meditation,
  sleep,
  water,
  food,
  coffee,
  medication,
  heart,
  noSmoking,
  noPhone,
  cleaning,
  plant,
  pet,
  people,
  work,
  money;

  /// Icon preselected for a new habit with the given goal type.
  static HabitIcon forGoalType(GoalType type) => switch (type) {
    GoalType.yesNo => check,
    GoalType.numeric => number,
    GoalType.time => timer,
  };
}
