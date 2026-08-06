import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/shared/mock/mock_extras.dart';
import 'package:pidelo_app/shared/mock/mock_products.dart';
import 'package:pidelo_app/shared/models/cart_item.dart';

void main() {
  group('CartItem pricing', () {
    final classic = MockProducts.all.firstWhere((p) => p.id == 'burger_classic');

    test('unitPrice equals product price when no extras selected', () {
      final item = CartItem(id: '1', product: classic, selectedExtras: const [], quantity: 1);
      expect(item.unitPrice, classic.price);
    });

    test('unitPrice adds the price of each selected extra, matching the prototype example', () {
      final item = CartItem(
        id: '1',
        product: classic,
        selectedExtras: const [MockExtras.cheese, MockExtras.bacon],
        quantity: 1,
      );
      // Clásica (18.90) + Queso (2.00) + Tocino (3.00) = 23.90
      expect(item.unitPrice, closeTo(23.90, 0.001));
    });

    test('lineTotal multiplies unitPrice by quantity', () {
      final item = CartItem(
        id: '1',
        product: classic,
        selectedExtras: const [MockExtras.cheese],
        quantity: 3,
      );
      expect(item.lineTotal, closeTo((18.90 + 2.00) * 3, 0.001));
    });
  });
}
