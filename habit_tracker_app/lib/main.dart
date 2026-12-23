import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'core/database/database_seeder.dart';
import 'core/database/drift/app_database.dart';
import 'core/database/drift/drift_habits_repository.dart';
import 'core/logger.dart';
import 'core/domain/habits_repository.dart';
import 'scaffold/app_shell.dart';
import 'ui/theme/modern_theme.dart';

/// Adds demo habits to an empty database. Debug builds only; enable with
/// `--dart-define=SEED=true`.
const _seedDemoData = bool.fromEnvironment('SEED');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initializeLogging();
  mainLogger.info('App starting');

  final repository = DriftHabitsRepository(AppDatabase());
  if (kDebugMode && _seedDemoData) {
    await seedDatabase(repository);
  }

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});

  final HabitsRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habits',
      theme: ModernTheme.light(),
      darkTheme: ModernTheme.dark(),
      themeMode: ThemeMode.system,
      home: AppShell(repository: repository),
    );
  }
}
