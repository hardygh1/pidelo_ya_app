/// Business-level constants that would eventually come from a
/// restaurant-tenant configuration endpoint once a backend exists.
abstract final class AppConstants {
  /// Peru's IGV (VAT) rate applied to every order subtotal.
  static const double taxRate = 0.18;

  static const String currencyLocale = 'es_PE';
  static const String currencySymbol = 'S/ ';

  static const int phoneDigitLength = 9;
}
