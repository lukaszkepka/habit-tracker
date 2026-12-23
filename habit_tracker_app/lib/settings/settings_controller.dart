import 'package:flutter/widgets.dart';

import '../core/domain/app_language.dart';
import '../core/domain/settings_repository.dart';
import '../core/logger.dart';
import '../l10n/l10n.dart';

/// Current app settings; listeners are notified when one of them changes.
class SettingsController extends ChangeNotifier {
  SettingsController(this._repository);

  final SettingsRepository _repository;

  AppLanguage? _language;

  /// Null until the user picks a language; the device language is then used.
  Locale? get locale => switch (_language) {
    null => null,
    final language => Locale(language.name),
  };

  /// Texts in the current language, for code without a [BuildContext].
  AppLocalizations get l10n => lookupAppLocalizations(
    // The same choice as MaterialApp makes when its locale is null.
    locale ??
        basicLocaleListResolution(
          WidgetsBinding.instance.platformDispatcher.locales,
          AppLocalizations.supportedLocales,
        ),
  );

  /// Reads the stored settings. The defaults stay when that fails.
  Future<void> load() async {
    try {
      _language = await _repository.getLanguage();
    } catch (e, stackTrace) {
      mainLogger.severe('Could not load the settings: $e', e, stackTrace);
    }
    notifyListeners();
  }

  /// Throws, and keeps the current language, when it can't be stored.
  Future<void> setLanguage(AppLanguage language) async {
    await _repository.setLanguage(language);
    _language = language;
    notifyListeners();
  }
}
