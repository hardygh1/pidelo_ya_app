import '../constants/app_constants.dart';

/// Pure validation functions shared by the onboarding screens. Kept
/// framework-free so they're trivial to unit test.
abstract final class Validators {
  /// A valid Peruvian mobile number: exactly [AppConstants.phoneDigitLength]
  /// digits, digits only.
  static bool isValidPhone(String value) {
    final digitsOnly = RegExp(r'^\d+$');
    return value.length == AppConstants.phoneDigitLength && digitsOnly.hasMatch(value);
  }

  /// A non-empty (after trimming) customer name.
  static bool isValidName(String value) => value.trim().isNotEmpty;
}
