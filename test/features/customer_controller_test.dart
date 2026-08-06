import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/features/authentication/application/customer_controller.dart';

void main() {
  group('CustomerController', () {
    late ProviderContainer container;

    setUp(() => container = ProviderContainer());
    tearDown(() => container.dispose());

    test('starts unidentified', () {
      expect(container.read(customerControllerProvider), isNull);
      expect(container.read(isCustomerIdentifiedProvider), isFalse);
    });

    test('setPhone stores the phone but customer is not yet identified', () {
      container.read(customerControllerProvider.notifier).setPhone('987654321');

      expect(container.read(customerControllerProvider)?.phone, '987654321');
      expect(container.read(isCustomerIdentifiedProvider), isFalse);
    });

    test('submitName completes the customer and flips isCustomerIdentifiedProvider', () async {
      final controller = container.read(customerControllerProvider.notifier);
      controller.setPhone('987654321');
      await controller.submitName('Bruno Guizado');

      final customer = container.read(customerControllerProvider);
      expect(customer?.phone, '987654321');
      expect(customer?.name, 'Bruno Guizado');
      expect(container.read(isCustomerIdentifiedProvider), isTrue);
    });

    test('reset clears the customer', () async {
      final controller = container.read(customerControllerProvider.notifier);
      controller.setPhone('987654321');
      await controller.submitName('Bruno');

      controller.reset();

      expect(container.read(customerControllerProvider), isNull);
      expect(container.read(isCustomerIdentifiedProvider), isFalse);
    });
  });
}
