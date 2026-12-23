/// Languages of the app. Stored by name, so don't rename the values; the name
/// is also the language code.
enum AppLanguage {
  en('English'),
  pl('Polski');

  const AppLanguage(this.label);

  /// Name in the language itself, so that it can be found in any language.
  final String label;
}
