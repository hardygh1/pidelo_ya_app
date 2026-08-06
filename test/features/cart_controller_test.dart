import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/features/cart/application/cart_controller.dart';
import 'package:pidelo_app/shared/mock/mock_extras.dart';
import 'package:pidelo_app/shared/mock/mock_products.dart';

void main() {
  group('CartController', () {
    late ProviderContainer container;
    final classic = MockProducts.all.firstWhere((p) => p.id == 'burger_classic'); // 18.90
    final fries = MockProducts.all.firstWhere((p) => p.id == 'combo_classic'); // 25.90

    setUp(() => container = ProviderContainer());
    tearDown(() => container.dispose());

    test('starts empty', () {
      expect(container.read(cartControllerProvider), isEmpty);
      expect(container.read(cartItemCountProvider), 0);
    });

    test('addItem appends a line and updates item count', () {
      container.read(cartControllerProvider.notifier).addItem(
            product: classic,
            selectedExtras: const [MockExtras.cheese, MockExtras.bacon],
            quantity: 1,
          );

      final items = container.read(cartControllerProvider);
      expect(items, hasLength(1));
      expect(container.read(cartItemCountProvider), 1);
    });

    test('subtotal/tax/total derive correctly from selected extras', () {
      final cart = container.read(cartControllerProvider.notifier);
      // Clásica (18.90) + Queso (2.00) + Tocino (3.00) = 23.90
      cart.addItem(
        product: classic,
        selectedExtras: const [MockExtras.cheese, MockExtras.bacon],
        quantity: 1,
      );

      final subtotal = container.read(cartSubtotalProvider);
      expect(subtotal, closeTo(23.90, 0.001));

      final tax = container.read(cartTaxProvider);
      expect(tax, closeTo(subtotal * 0.18, 0.0001));

      final total = container.read(cartTotalProvider);
      expect(total, closeTo(subtotal + tax, 0.0001));
    });

    test('incrementQuantity/decrementQuantity adjust only the targeted item', () {
      final cart = container.read(cartControllerProvider.notifier);
      cart.addItem(product: classic, selectedExtras: const [], quantity: 1);
      cart.addItem(product: fries, selectedExtras: const [], quantity: 1);

      final firstId = container.read(cartControllerProvider)[0].id;
      cart.incrementQuantity(firstId);

      final items = container.read(cartControllerProvider);
      expect(items[0].quantity, 2);
      expect(items[1].quantity, 1);
    });

    test('decrementQuantity never drops below 1', () {
      final cart = container.read(cartControllerProvider.notifier);
      cart.addItem(product: classic, selectedExtras: const [], quantity: 1);
      final id = container.read(cartControllerProvider).first.id;

      cart.decrementQuantity(id);

      expect(container.read(cartControllerProvider).first.quantity, 1);
    });

    test('removeItem drops the line entirely', () {
      final cart = container.read(cartControllerProvider.notifier);
      cart.addItem(product: classic, selectedExtras: const [], quantity: 1);
      final id = container.read(cartControllerProvider).first.id;

      cart.removeItem(id);

      expect(container.read(cartControllerProvider), isEmpty);
    });

    test('clear empties the cart', () {
      final cart = container.read(cartControllerProvider.notifier);
      cart.addItem(product: classic, selectedExtras: const [], quantity: 2);
      cart.clear();
      expect(container.read(cartControllerProvider), isEmpty);
      expect(container.read(cartTotalProvider), 0);
    });
  });
}
