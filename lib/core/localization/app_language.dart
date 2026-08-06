/// Languages the kiosk UI can be displayed in.
enum AppLanguage {
  es('ES'),
  en('EN');

  const AppLanguage(this.label);

  final String label;

  AppLanguage get other => this == AppLanguage.es ? AppLanguage.en : AppLanguage.es;
}
