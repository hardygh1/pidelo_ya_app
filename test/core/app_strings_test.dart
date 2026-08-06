import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/core/localization/app_language.dart';
import 'package:pidelo_app/core/localization/app_strings.dart';

void main() {
  group('AppStrings.get', () {
    test('resolves a known key in Spanish', () {
      expect(AppStrings.get('common.continue', AppLanguage.es), 'CONTINUAR');
    });

    test('resolves a known key in English', () {
      expect(AppStrings.get('common.continue', AppLanguage.en), 'CONTINUE');
    });

    test('falls back to the raw key when missing entirely', () {
      expect(AppStrings.get('this.key.does.not.exist', AppLanguage.es), 'this.key.does.not.exist');
    });

    test('interpolates params', () {
      final result = AppStrings.get('categories.greeting', AppLanguage.es, params: {'name': 'Bruno'});
      expect(result, 'Hola, Bruno');
    });

    test('AppLanguage.other toggles between es and en', () {
      expect(AppLanguage.es.other, AppLanguage.en);
      expect(AppLanguage.en.other, AppLanguage.es);
    });
  });
}
