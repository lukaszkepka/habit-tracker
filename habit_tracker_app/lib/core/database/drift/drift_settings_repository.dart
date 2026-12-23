import '../../domain/app_language.dart';
import '../../domain/settings_repository.dart';
import 'app_database.dart';

/// [SettingsRepository] backed by drift.
class DriftSettingsRepository implements SettingsRepository {
  DriftSettingsRepository(this._db);

  static const _languageKey = 'language';

  final AppDatabase _db;

  @override
  Future<AppLanguage?> getLanguage() async =>
      AppLanguage.values.asNameMap()[await _get(_languageKey)];

  @override
  Future<void> setLanguage(AppLanguage language) =>
      _set(_languageKey, language.name);

  Future<String?> _get(String key) async {
    final row = await (_db.select(
      _db.appSettings,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> _set(String key, String value) => _db
      .into(_db.appSettings)
      .insertOnConflictUpdate(
        AppSettingsCompanion.insert(key: key, value: value),
      );
}
