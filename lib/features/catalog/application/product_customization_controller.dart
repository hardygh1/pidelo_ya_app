import 'package:flutter_riverpod/flutter_riverpod.dart';

/// UI state for the product-customization screen: which extras are
/// selected and the chosen quantity.
class CustomizationState {
  const CustomizationState({this.selectedExtraIds = const {}, this.quantity = 1});

  final Set<String> selectedExtraIds;
  final int quantity;

  CustomizationState copyWith({Set<String>? selectedExtraIds, int? quantity}) => CustomizationState(
        selectedExtraIds: selectedExtraIds ?? this.selectedExtraIds,
        quantity: quantity ?? this.quantity,
      );
}

/// One controller instance per product id (via `.family`), auto-disposed
/// when the customization screen is left, so revisiting a product (or a
/// different one) always starts from a clean selection.
class CustomizationController extends AutoDisposeFamilyNotifier<CustomizationState, String> {
  @override
  CustomizationState build(String arg) => const CustomizationState();

  void toggleExtra(String extraId) {
    final updated = {...state.selectedExtraIds};
    if (!updated.add(extraId)) updated.remove(extraId);
    state = state.copyWith(selectedExtraIds: updated);
  }

  void increment() => state = state.copyWith(quantity: state.quantity + 1);

  void decrement() {
    if (state.quantity <= 1) return;
    state = state.copyWith(quantity: state.quantity - 1);
  }
}

final customizationControllerProvider =
    NotifierProvider.autoDispose.family<CustomizationController, CustomizationState, String>(
  CustomizationController.new,
);
