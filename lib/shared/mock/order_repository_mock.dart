import '../models/cart_item.dart';
import '../models/customer.dart';
import '../models/enums.dart';
import '../models/order.dart';
import '../repositories/order_repository.dart';
import '../services/id_generator.dart';

/// [OrderRepository] mock: keeps created orders in memory for the lifetime
/// of the app so the "Consultar Pedido" flow can look them up, simulating
/// what would otherwise be a database-backed order service.
class OrderRepositoryMock implements OrderRepository {
  static const _networkDelay = Duration(milliseconds: 700);

  final Map<int, Order> _orders = {};

  @override
  Future<Order> createOrder({
    required Customer customer,
    required List<CartItem> items,
    required double subtotal,
    required double tax,
    required double total,
    required PaymentMethod paymentMethod,
  }) async {
    await Future.delayed(_networkDelay);

    final order = Order(
      id: IdGenerator.next('order'),
      number: IdGenerator.nextOrderNumber(),
      customer: customer,
      items: items,
      subtotal: subtotal,
      tax: tax,
      total: total,
      paymentMethod: paymentMethod,
      status: OrderStatus.preparing,
      createdAt: DateTime.now(),
    );

    _orders[order.number] = order;
    return order;
  }

  @override
  Future<Order?> getOrderByNumber(int number) async {
    await Future.delayed(_networkDelay);
    return _orders[number];
  }
}
