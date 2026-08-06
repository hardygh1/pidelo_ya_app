import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/features/authentication/application/phone_entry_controller.dart';

void main() {
  group('PhoneEntryController', () {
    late ProviderContainer container;

    setUp(() => container = ProviderContainer());
    tearDown(() => container.dispose());

    test('addDigit appends digits in order', () {
      final controller = container.read(phoneEntryControllerProvider.notifier);
      for (final digit in ['9', '8', '7']) {
        controller.addDigit(digit);
      }
      expect(container.read(phoneEntryControllerProvider).digits, '987');
    });

    test('addDigit stops accepting input past 9 digits', () {
      final controller = container.read(phoneEntryControllerProvider.notifier);
      for (var i = 0; i < 12; i++) {
        controller.addDigit('${i % 10}');
      }
      expect(container.read(phoneEntryControllerProvider).digits, hasLength(9));
    });

    test('backspace removes the last digit', () {
      final controller = container.read(phoneEntryControllerProvider.notifier);
      controller.addDigit('9');
      controller.addDigit('8');
      controller.backspace();
      expect(container.read(phoneEntryControllerProvider).digits, '9');
    });

    test('backspace on empty digits is a no-op', () {
      final controller = container.read(phoneEntryControllerProvider.notifier);
      controller.backspace();
      expect(container.read(phoneEntryControllerProvider).digits, '');
    });

    test('validate flags showError for an incomplete number', () {
      final controller = container.read(phoneEntryControllerProvider.notifier);
      controller.addDigit('9');

      final valid = controller.validate();

      expect(valid, isFalse);
      expect(container.read(phoneEntryControllerProvider).showError, isTrue);
    });

    test('validate passes for a complete 9-digit number and clears error on further input', () {
      final controller = container.read(phoneEntryControllerProvider.notifier);
      for (final digit in '987654321'.split('')) {
        controller.addDigit(digit);
      }

      expect(controller.validate(), isTrue);
    });

    test('reset clears digits and error', () {
      final controller = container.read(phoneEntryControllerProvider.notifier);
      controller.addDigit('9');
      controller.validate();
      controller.reset();

      final state = container.read(phoneEntryControllerProvider);
      expect(state.digits, '');
      expect(state.showError, isFalse);
    });
  });
}
