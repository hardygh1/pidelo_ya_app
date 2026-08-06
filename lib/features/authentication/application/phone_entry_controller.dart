import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/validators.dart';

/// UI state for the phone-entry screen's on-screen numeric keypad.
class PhoneEntryState {
  const PhoneEntryState({this.digits = '', this.showError = false});

  final String digits;
  final bool showError;

  PhoneEntryState copyWith({String? digits, bool? showError}) => PhoneEntryState(
        digits: digits ?? this.digits,
        showError: showError ?? this.showError,
      );
}

/// Drives the phone-entry screen without any [StatefulWidget]/`setState`:
/// digit input, backspace and validation all flow through Riverpod state.
class PhoneEntryController extends Notifier<PhoneEntryState> {
  @override
  PhoneEntryState build() => const PhoneEntryState();

  void addDigit(String digit) {
    if (state.digits.length >= AppConstants.phoneDigitLength) return;
    state = state.copyWith(digits: state.digits + digit, showError: false);
  }

  void backspace() {
    if (state.digits.isEmpty) return;
    state = state.copyWith(digits: state.digits.substring(0, state.digits.length - 1));
  }

  /// Validates the current digits, flips [PhoneEntryState.showError] when
  /// invalid, and returns whether the caller may proceed.
  bool validate() {
    final valid = Validators.isValidPhone(state.digits);
    if (!valid) state = state.copyWith(showError: true);
    return valid;
  }

  void reset() => state = const PhoneEntryState();
}

final phoneEntryControllerProvider = NotifierProvider<PhoneEntryController, PhoneEntryState>(
  PhoneEntryController.new,
);
