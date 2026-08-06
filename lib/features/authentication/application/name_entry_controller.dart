import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/validators.dart';
import 'customer_controller.dart';

/// UI state for the name-entry screen's on-screen QWERTY keyboard.
class NameEntryState {
  const NameEntryState({this.name = '', this.showError = false, this.isSubmitting = false});

  final String name;
  final bool showError;
  final bool isSubmitting;

  NameEntryState copyWith({String? name, bool? showError, bool? isSubmitting}) => NameEntryState(
        name: name ?? this.name,
        showError: showError ?? this.showError,
        isSubmitting: isSubmitting ?? this.isSubmitting,
      );
}

/// Drives the name-entry screen without any [StatefulWidget]/`setState`.
class NameEntryController extends Notifier<NameEntryState> {
  @override
  NameEntryState build() => const NameEntryState();

  void addChar(String char) => state = state.copyWith(name: state.name + char, showError: false);

  void addSpace() => state = state.copyWith(name: '${state.name} ');

  void backspace() {
    if (state.name.isEmpty) return;
    state = state.copyWith(name: state.name.substring(0, state.name.length - 1));
  }

  /// Validates the name, persists it via [CustomerController] (simulating
  /// the "save customer" API call) and returns whether the caller may
  /// proceed to the next screen.
  Future<bool> submit() async {
    if (!Validators.isValidName(state.name)) {
      state = state.copyWith(showError: true);
      return false;
    }
    state = state.copyWith(isSubmitting: true);
    await ref.read(customerControllerProvider.notifier).submitName(state.name.trim());
    state = state.copyWith(isSubmitting: false);
    return true;
  }

  void reset() => state = const NameEntryState();
}

final nameEntryControllerProvider = NotifierProvider<NameEntryController, NameEntryState>(
  NameEntryController.new,
);
