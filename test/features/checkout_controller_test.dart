import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/features/checkout/application/checkout_controller.dart';
import 'package:pidelo_app/shared/mock/repository_providers.dart';
import 'package:pidelo_app/shared/models/enums.dart';
import 'package:pidelo_app/shared/repositories/checkout_repository.dart';

/// Instant fake so the "processing" transition can be asserted without
/// waiting on the real 3-second mock delay.
class _InstantCheckoutRepository implements CheckoutRepository {
  @override
  Future<void> processPayment({required PaymentMethod method, required double amount}) async {}
}

class _FailingCheckoutRepository implements CheckoutRepository {
  @override
  Future<void> processPayment({required PaymentMethod method, required double amount}) {
    throw Exception('terminal offline');
  }
}

void main() {
  group('CheckoutController', () {
    test('starts idle', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(checkoutControllerProvider).status, CheckoutStatus.idle);
    });

    test('pay transitions idle -> processing -> success', () async {
      final container = ProviderContainer(
        overrides: [checkoutRepositoryProvider.overrideWithValue(_InstantCheckoutRepository())],
      );
      addTearDown(container.dispose);

      final future = container.read(checkoutControllerProvider.notifier).pay(
            method: PaymentMethod.nfc,
            amount: 45.78,
          );

      expect(container.read(checkoutControllerProvider).status, CheckoutStatus.processing);
      expect(container.read(checkoutControllerProvider).selectedMethod, PaymentMethod.nfc);

      await future;

      expect(container.read(checkoutControllerProvider).status, CheckoutStatus.success);
    });

    test('pay transitions to error when the repository throws', () async {
      final container = ProviderContainer(
        overrides: [checkoutRepositoryProvider.overrideWithValue(_FailingCheckoutRepository())],
      );
      addTearDown(container.dispose);

      await container.read(checkoutControllerProvider.notifier).pay(
            method: PaymentMethod.qr,
            amount: 10,
          );

      expect(container.read(checkoutControllerProvider).status, CheckoutStatus.error);
    });

    test('reset returns to idle', () async {
      final container = ProviderContainer(
        overrides: [checkoutRepositoryProvider.overrideWithValue(_InstantCheckoutRepository())],
      );
      addTearDown(container.dispose);

      await container.read(checkoutControllerProvider.notifier).pay(method: PaymentMethod.chip, amount: 10);
      container.read(checkoutControllerProvider.notifier).reset();

      expect(container.read(checkoutControllerProvider).status, CheckoutStatus.idle);
    });
  });
}
