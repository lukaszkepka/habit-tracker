import 'package:drift/drift.dart';

import '../../../domain/habit_appearance.dart';
import '../../../domain/habit_definition.dart' show GoalType, HabitPeriod;

@DataClassName('HabitDefinitionRow')
class HabitDefinitions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get description => text().withDefault(const Constant(''))();

  TextColumn get period => textEnum<HabitPeriod>()();
  TextColumn get goalType => textEnum<GoalType>()();

  /// Count, minutes or 1 (yes/no) depending on [goalType].
  // ignore: recursive_getters
  IntColumn get goalTarget =>
      integer().check(goalTarget.isBiggerThanValue(0))();
  TextColumn get goalUnit => text().nullable()();

  /// Yes/no goals: true = "do it", false = "don't do it".
  BoolColumn get yesNoDo => boolean().withDefault(const Constant(true))();

  // The defaults are only needed to add the columns to an existing table.
  TextColumn get tint =>
      textEnum<HabitTint>().withDefault(const Constant('teal'))();
  TextColumn get icon =>
      textEnum<HabitIcon>().withDefault(const Constant('check'))();

  /// Weekday bitmask (bit 0 = Monday ... bit 6 = Sunday).
  IntColumn get activeDays => integer().withDefault(const Constant(0x7f))();

  /// Weekday bitmask for reminders, same encoding as [activeDays].
  IntColumn get notificationDays =>
      integer().withDefault(const Constant(0x7f))();

  DateTimeColumn get startDate => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get endDate => dateTime().nullable()();

  /// Minutes since midnight for the reminder; null = no notification.
  IntColumn get notificationTimeMinutes => integer().nullable()();

  /// Position in the user-ordered habit list.
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  /// Most recent log date for this habit. Updated when logging occurs.
  DateTimeColumn get lastRecordedAt => dateTime().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
