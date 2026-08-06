import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/features/authentication/application/customer_controller.dart';
import 'package:pidelo_app/features/authentication/application/name_entry_controller.dart';

void main() {
  group('NameEntryController', () {
    late ProviderContainer container;

    setUp(() => container = ProviderContainer());
    tearDown(() => container.dispose());

    test('addChar/addSpace build up the name', () {
      final controller = container.read(nameEntryControllerProvider.notifier);
      for (final char in ['J', 'U', 'A', 'N']) {
        controller.addChar(char);
      }
      controller.addSpace();
      controller.addChar('P');

      expect(container.read(nameEntryControllerProvider).name, 'JUAN P');
    });

    test('backspace removes the last character', () {
      final controller = container.read(nameEntryControllerProvider.notifier);
      controller.addChar('A');
      controller.addChar('B');
      controller.backspace();

      expect(container.read(nameEntryControllerProvider).name, 'A');
    });

    test('submit with an empty name flags showError and does not proceed', () async {
      final controller = container.read(nameEntryControllerProvider.notifier);
      final proceed = await controller.submit();

      expect(proceed, isFalse);
      expect(container.read(nameEntryControllerProvider).showError, isTrue);
    });

    test('submit with a valid name saves it via CustomerController', () async {
      final controller = container.read(nameEntryControllerProvider.notifier);
      controller.addChar('A');
      controller.addChar('n');
      controller.addChar('a');

      final proceed = await controller.submit();

      expect(proceed, isTrue);
      expect(container.read(nameEntryControllerProvider).isSubmitting, isFalse);
      expect(container.read(customerControllerProvider)?.name, 'Ana');
    });
  });
}
