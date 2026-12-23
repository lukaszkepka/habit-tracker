import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'core/database/database_seeder.dart';
import 'core/database/drift/app_database.dart';
import 'core/database/drift/drift_habits_repository.dart';
import 'core/database/drift/drift_settings_repository.dart';
import 'core/logger.dart';
import 'core/domain/habits_repository.dart';
import 'l10n/l10n.dart';
import 'notifications/reminder_service.dart';
import 'scaffold/app_shell.dart';
import 'settings/settings_controller.dart';
import 'ui/theme/modern_theme.dart';

/// Adds demo habits to an empty database. Debug builds only; enable with
/// `--dart-define=SEED=true`.
const _seedDemoData = bool.fromEnvironment('SEED');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initializeLogging();
  mainLogger.info('App starting');

  final database = AppDatabase();
  final repository = DriftHabitsRepository(database);
  if (kDebugMode && _seedDemoData) {
    await seedDatabase(repository);
  }

  final settings = SettingsController(DriftSettingsRepository(database));
  await settings.load();
  await reminderService.start(repository, settings);

  runApp(MyApp(repository: repository, settings: settings));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository, required this.settings});

  final HabitsRepository repository;
  final SettingsController settings;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) => MaterialApp(
        onGenerateTitle: (context) => context.l10n.habits,
        locale: settings.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ModernTheme.light(),
        darkTheme: ModernTheme.dark(),
        themeMode: ThemeMode.system,
        home: AppShell(repository: repository, settings: settings),
      ),
    );
  }
}
