import 'package:freezed_annotation/freezed_annotation.dart';

import 'extra.dart';
import 'product.dart';

part 'cart_item.freezed.dart';
part 'cart_item.g.dart';

/// One line in the customer's cart: a [product], the [selectedExtras] the
/// customer chose during customization, and a [quantity].
@freezed
abstract class CartItem with _$CartItem {
  const CartItem._();

  const factory CartItem({
    required String id,
    required Product product,
    required List<Extra> selectedExtras,
    required int quantity,
  }) = _CartItem;

  factory CartItem.fromJson(Map<String, dynamic> json) => _$CartItemFromJson(json);

  /// Product price plus the sum of every selected extra.
  double get unitPrice =>
      product.price + selectedExtras.fold<double>(0, (sum, extra) => sum + extra.price);

  /// [unitPrice] multiplied by [quantity].
  double get lineTotal => unitPrice * quantity;
}
