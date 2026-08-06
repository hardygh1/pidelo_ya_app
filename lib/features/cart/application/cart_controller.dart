import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../shared/models/cart_item.dart';
import '../../../shared/models/extra.dart';
import '../../../shared/models/product.dart';
import '../../../shared/services/id_generator.dart';

/// The customer's cart for the current kiosk session. All pricing math
/// (subtotal/IGV/total) is derived from this list via the providers below.
class CartController extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() => [];

  void addItem({
    required Product product,
    required List<Extra> selectedExtras,
    required int quantity,
  }) {
    state = [
      ...state,
      CartItem(
        id: IdGenerator.next('cart_item'),
        product: product,
        selectedExtras: selectedExtras,
        quantity: quantity,
      ),
    ];
  }

  void incrementQuantity(String itemId) {
    state = [
      for (final item in state)
        if (item.id == itemId) item.copyWith(quantity: item.quantity + 1) else item,
    ];
  }

  void decrementQuantity(String itemId) {
    state = [
      for (final item in state)
        if (item.id == itemId && item.quantity > 1)
          item.copyWith(quantity: item.quantity - 1)
        else
          item,
    ];
  }

  void removeItem(String itemId) {
    state = state.where((item) => item.id != itemId).toList();
  }

  void clear() => state = [];
}

final cartControllerProvider = NotifierProvider<CartController, List<CartItem>>(CartController.new);

/// Total item count (sum of quantities) shown on the cart badge.
final cartItemCountProvider = Provider<int>((ref) {
  return ref.watch(cartControllerProvider).fold<int>(0, (sum, item) => sum + item.quantity);
});

final cartSubtotalProvider = Provider<double>((ref) {
  return ref.watch(cartControllerProvider).fold<double>(0, (sum, item) => sum + item.lineTotal);
});

final cartTaxProvider = Provider<double>((ref) {
  return ref.watch(cartSubtotalProvider) * AppConstants.taxRate;
});

final cartTotalProvider = Provider<double>((ref) {
  return ref.watch(cartSubtotalProvider) + ref.watch(cartTaxProvider);
});
