import '../models/enums.dart';

/// Simulates a payment terminal. There is no real payment gateway in this
/// MVP: [processPayment] simply waits and resolves, standing in for the
/// eventual NFC/chip/QR payment integration.
abstract class CheckoutRepository {
  Future<void> processPayment({
    required PaymentMethod method,
    required double amount,
  });
}
