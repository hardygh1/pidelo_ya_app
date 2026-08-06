import 'package:intl/intl.dart';

import '../constants/app_constants.dart';

/// Formats amounts as Peruvian Soles (`S/ 45.78`), matching the prototype.
///
/// Deliberately uses the `en_US` number pattern (period decimal separator,
/// symbol prefixed) rather than `es_PE`'s actual pattern (comma decimal,
/// symbol suffixed) -- the approved prototype shows `S/ 45.78`, not
/// `45,78 S/`.
abstract final class CurrencyFormatter {
  static final NumberFormat _format = NumberFormat.currency(
    locale: 'en_US',
    symbol: AppConstants.currencySymbol,
    decimalDigits: 2,
  );

  static String format(double amount) => _format.format(amount);
}
