import 'package:freezed_annotation/freezed_annotation.dart';

import 'cart_item.dart';
import 'customer.dart';
import 'enums.dart';

part 'order.freezed.dart';
part 'order.g.dart';

/// A placed order: a snapshot of the [Customer], the [CartItem]s, computed
/// totals, the chosen [PaymentMethod] and its current [OrderStatus].
@freezed
abstract class Order with _$Order {
  const Order._();

  const factory Order({
    required String id,
    required int number,
    required Customer customer,
    required List<CartItem> items,
    required double subtotal,
    required double tax,
    required double total,
    required PaymentMethod paymentMethod,
    required OrderStatus status,
    required DateTime createdAt,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

  /// Kiosk-facing order number, e.g. `#125`.
  String get displayNumber => '#$number';
}
