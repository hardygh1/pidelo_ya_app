import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/core/utils/currency_formatter.dart';

void main() {
  group('CurrencyFormatter.format', () {
    test('formats a whole number with the S/ prefix and two decimals', () {
      expect(CurrencyFormatter.format(45), 'S/ 45.00');
    });

    test('formats a decimal amount matching the prototype example', () {
      expect(CurrencyFormatter.format(45.78), 'S/ 45.78');
    });

    test('rounds to two decimal places', () {
      expect(CurrencyFormatter.format(6.984), 'S/ 6.98');
    });

    test('formats zero', () {
      expect(CurrencyFormatter.format(0), 'S/ 0.00');
    });
  });
}
