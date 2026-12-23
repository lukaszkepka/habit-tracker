import 'package:drift/drift.dart';

import 'habit_definitions.dart';

@DataClassName('HabitLogRow')
class HabitLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get habitDefinitionId => integer().references(
    HabitDefinitions,
    #id,
    onDelete: KeyAction.cascade,
  )();
  DateTimeColumn get loggedAt => dateTime().withDefault(currentDateAndTime)();

  /// Count, minutes, or 1/0 for yes/no goals.
  IntColumn get value => integer().nullable()();
  TextColumn get note => text().nullable()();
}
