import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/features/order/application/order_controller.dart';
import 'package:pidelo_app/shared/mock/mock_products.dart';
import 'package:pidelo_app/shared/models/cart_item.dart';
import 'package:pidelo_app/shared/models/customer.dart';
import 'package:pidelo_app/shared/models/enums.dart';

void main() {
  group('OrderController', () {
    late ProviderContainer container;

    setUp(() => container = ProviderContainer());
    tearDown(() => container.dispose());

    test('starts with no order', () {
      expect(container.read(orderControllerProvider), isNull);
    });

    test('placeOrder creates and stores the order', () async {
      final product = MockProducts.all.first;
      final order = await container.read(orderControllerProvider.notifier).placeOrder(
            customer: const Customer(phone: '987654321', name: 'Bruno'),
            items: [CartItem(id: '1', product: product, selectedExtras: const [], quantity: 2)],
            subtotal: product.price * 2,
            tax: product.price * 2 * 0.18,
            total: product.price * 2 * 1.18,
            paymentMethod: PaymentMethod.nfc,
          );

      expect(container.read(orderControllerProvider)?.id, order.id);
      expect(order.customer.name, 'Bruno');
      expect(order.items, hasLength(1));
      expect(order.status, OrderStatus.preparing);
    });

    test('reset clears the stored order', () async {
      final product = MockProducts.all.first;
      final controller = container.read(orderControllerProvider.notifier);
      await controller.placeOrder(
        customer: const Customer(phone: '987654321', name: 'Bruno'),
        items: [CartItem(id: '1', product: product, selectedExtras: const [], quantity: 1)],
        subtotal: product.price,
        tax: product.price * 0.18,
        total: product.price * 1.18,
        paymentMethod: PaymentMethod.qr,
      );

      controller.reset();

      expect(container.read(orderControllerProvider), isNull);
    });
  });
}
