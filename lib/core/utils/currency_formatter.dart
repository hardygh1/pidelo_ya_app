import 'package:intl/intl.dart';

import '../constants/app_constants.dart';

/// Formats amounts as Peruvian Soles (`S/ 45.78`), matching the prototype.
abstract final class CurrencyFormatter {
  static final NumberFormat _format = NumberFormat.currency(
    locale: AppConstants.currencyLocale,
    symbol: AppConstants.currencySymbol,
    decimalDigits: 2,
  );

  static String format(double amount) => _format.format(amount);
}
