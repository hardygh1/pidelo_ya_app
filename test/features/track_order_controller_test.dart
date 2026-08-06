import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/features/customer/application/track_order_controller.dart';
import 'package:pidelo_app/shared/mock/mock_products.dart';
import 'package:pidelo_app/shared/mock/repository_providers.dart';
import 'package:pidelo_app/shared/models/cart_item.dart';
import 'package:pidelo_app/shared/models/customer.dart';
import 'package:pidelo_app/shared/models/enums.dart';

void main() {
  group('TrackOrderController', () {
    late ProviderContainer container;

    setUp(() => container = ProviderContainer());
    tearDown(() => container.dispose());

    test('search with non-numeric input resolves to no result without hitting the repository', () async {
      final controller = container.read(trackOrderControllerProvider.notifier);
      controller.setQuery('abc');

      await controller.search();

      final state = container.read(trackOrderControllerProvider);
      expect(state.searched, isTrue);
      expect(state.result.value, isNull);
    });

    test('search finds a previously created order by number', () async {
      final product = MockProducts.all.first;
      final created = await container.read(orderRepositoryProvider).createOrder(
            customer: const Customer(phone: '987654321', name: 'Bruno'),
            items: [CartItem(id: '1', product: product, selectedExtras: const [], quantity: 1)],
            subtotal: product.price,
            tax: product.price * 0.18,
            total: product.price * 1.18,
            paymentMethod: PaymentMethod.nfc,
          );

      final controller = container.read(trackOrderControllerProvider.notifier);
      controller.setQuery('${created.number}');
      await controller.search();

      final state = container.read(trackOrderControllerProvider);
      expect(state.result.value?.id, created.id);
    });

    test('search returns null for a number that was never created', () async {
      final controller = container.read(trackOrderControllerProvider.notifier);
      controller.setQuery('1');
      await controller.search();

      expect(container.read(trackOrderControllerProvider).result.value, isNull);
    });
  });
}
