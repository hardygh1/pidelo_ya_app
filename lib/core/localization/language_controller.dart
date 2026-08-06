import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_language.dart';

/// Holds the currently selected UI language for the whole app.
class LanguageController extends Notifier<AppLanguage> {
  @override
  AppLanguage build() => AppLanguage.es;

  void set(AppLanguage language) => state = language;

  void toggle() => state = state.other;
}

final languageControllerProvider = NotifierProvider<LanguageController, AppLanguage>(
  LanguageController.new,
);
