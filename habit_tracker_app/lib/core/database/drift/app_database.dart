import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../domain/habit_appearance.dart' show HabitIcon, HabitTint;
import '../../domain/habit_definition.dart' show GoalType, HabitPeriod;
import 'tables/app_settings.dart';
import 'tables/habit_definitions.dart';
import 'tables/habit_logs.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [HabitDefinitions, HabitLogs, AppSettings])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'habit_tracker',
              // Only used on web; files live in web/ and must match the
              // sqlite3 and drift versions in pubspec.lock.
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from >= 2) {
        await transaction(() async {
          if (from == 2) await _addAppearance(m);
          // Version 3 -> 4.
          await m.createTable(appSettings);
        });
        return;
      }
      // Version 1 was pre-release: drop everything and start fresh.
      for (final table in allTables.toList().reversed) {
        await m.deleteTable(table.actualTableName);
      }
      await m.createAll();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Version 2 -> 3. Habits keep the look they had when the color was derived
  /// from the id and the icon from the goal type.
  Future<void> _addAppearance(Migrator m) async {
    await m.addColumn(habitDefinitions, habitDefinitions.tint);
    await m.addColumn(habitDefinitions, habitDefinitions.icon);
    await customStatement('''
      UPDATE habit_definitions SET
        tint = CASE id % 5
          WHEN 0 THEN 'teal'
          WHEN 1 THEN 'amber'
          WHEN 2 THEN 'coral'
          WHEN 3 THEN 'violet'
          ELSE 'blue'
        END,
        icon = CASE goal_type
          WHEN 'numeric' THEN 'number'
          WHEN 'time' THEN 'timer'
          ELSE 'check'
        END
    ''');
  }
}
