import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/mock/repository_providers.dart';
import '../../../shared/models/enums.dart';

enum CheckoutStatus { idle, processing, success, error }

class CheckoutState {
  const CheckoutState({this.status = CheckoutStatus.idle, this.selectedMethod});

  final CheckoutStatus status;
  final PaymentMethod? selectedMethod;

  CheckoutState copyWith({CheckoutStatus? status, PaymentMethod? selectedMethod}) => CheckoutState(
        status: status ?? this.status,
        selectedMethod: selectedMethod ?? this.selectedMethod,
      );
}

/// Drives the simulated payment terminal: selecting a method triggers a
/// ~3s "processing" window (via [CheckoutRepository]) before resolving to
/// success or error.
class CheckoutController extends Notifier<CheckoutState> {
  @override
  CheckoutState build() => const CheckoutState();

  Future<void> pay({required PaymentMethod method, required double amount}) async {
    state = state.copyWith(status: CheckoutStatus.processing, selectedMethod: method);
    try {
      await ref.read(checkoutRepositoryProvider).processPayment(method: method, amount: amount);
      state = state.copyWith(status: CheckoutStatus.success);
    } catch (_) {
      state = state.copyWith(status: CheckoutStatus.error);
    }
  }

  void reset() => state = const CheckoutState();
}

final checkoutControllerProvider = NotifierProvider<CheckoutController, CheckoutState>(
  CheckoutController.new,
);
