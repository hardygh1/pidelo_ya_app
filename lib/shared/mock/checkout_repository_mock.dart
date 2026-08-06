import '../../core/constants/app_durations.dart';
import '../models/enums.dart';
import '../repositories/checkout_repository.dart';

/// [CheckoutRepository] mock: simulates the 3-second "processing" window a
/// real payment terminal would take, then always resolves successfully.
/// There is no payment gateway in this MVP.
class CheckoutRepositoryMock implements CheckoutRepository {
  @override
  Future<void> processPayment({
    required PaymentMethod method,
    required double amount,
  }) async {
    await Future.delayed(AppDurations.paymentProcessing);
  }
}
