import 'habit_definition.dart';

/// Color of a habit. Stored by name, so don't rename the values. New habits
/// get the first unused one, so neighbours should be easy to tell apart.
enum HabitTint {
  teal('Teal'),
  amber('Amber'),
  coral('Coral'),
  violet('Violet'),
  blue('Blue'),
  pink('Pink'),
  green('Green'),
  brown('Brown'),
  cyan('Cyan'),
  orange('Orange'),
  indigo('Indigo'),
  lime('Lime'),
  magenta('Magenta'),
  slate('Slate'),
  yellow('Yellow'),
  crimson('Crimson'),
  forest('Forest'),
  navy('Navy'),
  plum('Plum'),
  olive('Olive');

  const HabitTint(this.label);

  final String label;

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

/// Icon of a habit. Stored by name, so don't rename the values.
enum HabitIcon {
  check('Check'),
  number('Number'),
  timer('Timer'),
  book('Book'),
  write('Writing'),
  study('Study'),
  language('Language'),
  code('Code'),
  music('Music'),
  art('Art'),
  dumbbell('Dumbbell'),
  run('Running'),
  walk('Walking'),
  bike('Cycling'),
  swim('Swimming'),
  meditation('Meditation'),
  sleep('Sleep'),
  water('Water'),
  food('Food'),
  coffee('Coffee'),
  medication('Medication'),
  heart('Heart'),
  noSmoking('No smoking'),
  noPhone('No phone'),
  cleaning('Cleaning'),
  plant('Plant'),
  pet('Pet'),
  people('People'),
  work('Work'),
  money('Money');

  const HabitIcon(this.label);

  final String label;

  /// Icon preselected for a new habit with the given goal type.
  static HabitIcon forGoalType(GoalType type) => switch (type) {
    GoalType.yesNo => check,
    GoalType.numeric => number,
    GoalType.time => timer,
  };
}
