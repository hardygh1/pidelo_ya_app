import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/shared/services/id_generator.dart';

void main() {
  group('IdGenerator', () {
    test('next prefixes the generated id', () {
      expect(IdGenerator.next('cart_item'), startsWith('cart_item_'));
    });

    test('next produces distinct ids across calls', () {
      final ids = List.generate(20, (_) => IdGenerator.next('x'));
      expect(ids.toSet().length, ids.length);
    });

    test('nextOrderNumber stays within the 3-digit kiosk range', () {
      for (var i = 0; i < 50; i++) {
        expect(IdGenerator.nextOrderNumber(), inInclusiveRange(100, 999));
      }
    });
  });
}
