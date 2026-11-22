import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../domain/habit_definition.dart' show GoalType, HabitPeriod;
import 'tables/habit_definitions.dart';
import 'tables/habit_logs.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [HabitDefinitions, HabitLogs])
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
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        // Pre-release: drop everything and start fresh instead of migrating.
        onUpgrade: (m, from, to) async {
          for (final table in allTables.toList().reversed) {
            await m.deleteTable(table.actualTableName);
          }
          await m.createAll();
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
