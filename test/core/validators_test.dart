import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/core/utils/validators.dart';

void main() {
  group('Validators.isValidPhone', () {
    test('accepts exactly 9 digits', () {
      expect(Validators.isValidPhone('987654321'), isTrue);
    });

    test('rejects fewer than 9 digits', () {
      expect(Validators.isValidPhone('12345678'), isFalse);
    });

    test('rejects more than 9 digits', () {
      expect(Validators.isValidPhone('1234567890'), isFalse);
    });

    test('rejects non-digit characters', () {
      expect(Validators.isValidPhone('98765432a'), isFalse);
    });

    test('rejects an empty string', () {
      expect(Validators.isValidPhone(''), isFalse);
    });
  });

  group('Validators.isValidName', () {
    test('accepts a non-empty name', () {
      expect(Validators.isValidName('Juan Pérez'), isTrue);
    });

    test('rejects an empty string', () {
      expect(Validators.isValidName(''), isFalse);
    });

    test('rejects a whitespace-only string', () {
      expect(Validators.isValidName('   '), isFalse);
    });
  });
}
