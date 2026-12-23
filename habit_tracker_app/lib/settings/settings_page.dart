import 'package:flutter/material.dart';

import '../core/domain/app_language.dart';
import '../core/logger.dart';
import '../l10n/l10n.dart';
import '../ui/components/language_flag.dart';
import '../ui/components/section_header.dart';
import '../ui/theme/app_tokens.dart';
import 'settings_controller.dart';

/// App settings (see docs/features/settings.md). Changes apply immediately.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.settings});

  final SettingsController settings;

  Future<void> _setLanguage(BuildContext context, AppLanguage language) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = context.l10n.couldNotSaveLanguage;
    try {
      await settings.setLanguage(language);
    } catch (e, stackTrace) {
      mainLogger.severe('Could not save the language: $e', e, stackTrace);
      if (!messenger.mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(message), duration: AppMotion.snackBar),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.maxContentWidth,
          ),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.l),
            children: [
              SectionHeader(
                l10n.language,
                padding: const EdgeInsets.only(bottom: AppSpacing.m),
              ),
              InputDecorator(
                decoration: const InputDecoration(),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<AppLanguage>(
                    // The displayed language, also when none was picked yet.
                    value: AppLanguage.values.byName(l10n.localeName),
                    isExpanded: true,
                    isDense: true,
                    borderRadius: BorderRadius.circular(AppRadius.s),
                    items: [
                      for (final language in AppLanguage.values)
                        DropdownMenuItem(
                          value: language,
                          child: Row(
                            children: [
                              LanguageFlag(language),
                              const SizedBox(width: AppSpacing.m),
                              Expanded(
                                child: Text(
                                  language.label,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                    onChanged: (language) {
                      if (language != null) _setLanguage(context, language);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
