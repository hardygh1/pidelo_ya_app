import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_strings.dart';
import 'language_controller.dart';

/// Shorthand for reading a translated string against the currently
/// selected [languageControllerProvider] value: `ref.tr('welcome.brand')`.
extension L10nWidgetRefX on WidgetRef {
  String tr(String key, {Map<String, String>? params}) {
    final language = watch(languageControllerProvider);
    return AppStrings.get(key, language, params: params);
  }
}
