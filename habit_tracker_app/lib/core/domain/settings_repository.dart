import 'app_language.dart';

/// Storage abstraction for the app settings.
abstract interface class SettingsRepository {
  /// Null when the user has not picked a language yet.
  Future<AppLanguage?> getLanguage();
  Future<void> setLanguage(AppLanguage language);
}
