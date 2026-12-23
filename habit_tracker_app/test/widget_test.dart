import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:habit_tracker_app/core/database/database_seeder.dart';
import 'package:habit_tracker_app/core/database/drift/app_database.dart';
import 'package:habit_tracker_app/core/database/drift/drift_habits_repository.dart';
import 'package:habit_tracker_app/core/database/drift/drift_settings_repository.dart';
import 'package:habit_tracker_app/main.dart';
import 'package:habit_tracker_app/settings/settings_controller.dart';

void main() {
  late AppDatabase db;
  late DriftHabitsRepository repository;

  setUp(() {
    db = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        // Otherwise drift leaves a timer pending when the widgets go away.
        closeStreamsSynchronously: true,
      ),
    );
    repository = DriftHabitsRepository(db);
  });

  tearDown(() => db.close());

  test('seeding fills an empty database once', () async {
    final now = DateTime(2026, 11, 19); // Thursday
    await seedDatabase(repository, now: now);
    await seedDatabase(repository, now: now);

    final habits = await repository.watchHabits().first;
    expect(habits.map((h) => h.name),
        ['Practice guitar', 'Train', 'Read', 'Do not use social media']);
    expect(habits.first.lastRecordedAt, DateTime(2026, 11, 19, 12));
  });

  testWidgets('shows habits from the drift repository', (tester) async {
    // This week builds its list lazily; a tall screen fits every habit.
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 2000);
    addTearDown(tester.view.reset);

    await tester.runAsync(() => seedDatabase(repository, now: DateTime(2026, 11, 19)));

    await tester.pumpWidget(
      MyApp(
        repository: repository,
        settings: SettingsController(DriftSettingsRepository(db)),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pump();

    expect(find.text('Practice guitar'), findsOneWidget);
    expect(find.text('Train'), findsOneWidget);
    expect(find.text('Read'), findsOneWidget);
    expect(find.text('Do not use social media'), findsOneWidget);

    // Dispose the stream subscription before the database closes.
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('only the habit tiles scroll on This week', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    addTearDown(tester.view.reset);

    await tester.runAsync(() => seedDatabase(repository, now: DateTime(2026, 11, 19)));

    await tester.pumpWidget(
      MyApp(
        repository: repository,
        settings: SettingsController(DriftSettingsRepository(db)),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();

    final header = find.textContaining(' · Practice guitar');
    final tile = find.text('Practice guitar');
    final headerTop = tester.getTopLeft(header).dy;
    final tileTop = tester.getTopLeft(tile).dy;

    await tester.drag(tile, const Offset(0, -60));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    expect(tester.getTopLeft(header).dy, headerTop);
    expect(tester.getTopLeft(tile).dy, lessThan(tileTop));

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
