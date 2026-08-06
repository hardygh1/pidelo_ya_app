import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/mock/repository_providers.dart';
import '../../../shared/models/cart_item.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/order.dart';

/// Holds the most recently placed order (created right after a successful
/// payment) so the success and thank-you screens can display its number.
class OrderController extends Notifier<Order?> {
  @override
  Order? build() => null;

  Future<Order> placeOrder({
    required Customer customer,
    required List<CartItem> items,
    required double subtotal,
    required double tax,
    required double total,
    required PaymentMethod paymentMethod,
  }) async {
    final repository = ref.read(orderRepositoryProvider);
    final order = await repository.createOrder(
      customer: customer,
      items: items,
      subtotal: subtotal,
      tax: tax,
      total: total,
      paymentMethod: paymentMethod,
    );
    state = order;
    return order;
  }

  void reset() => state = null;
}

final orderControllerProvider = NotifierProvider<OrderController, Order?>(OrderController.new);
