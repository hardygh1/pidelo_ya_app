import '../models/cart_item.dart';
import '../models/customer.dart';
import '../models/enums.dart';
import '../models/order.dart';

/// Creates and looks up orders. `getOrderByNumber` backs the "Consultar
/// Pedido" flow from the welcome screen.
abstract class OrderRepository {
  Future<Order> createOrder({
    required Customer customer,
    required List<CartItem> items,
    required double subtotal,
    required double tax,
    required double total,
    required PaymentMethod paymentMethod,
  });

  Future<Order?> getOrderByNumber(int number);
}
