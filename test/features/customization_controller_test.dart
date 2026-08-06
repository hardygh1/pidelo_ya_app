import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/features/catalog/application/product_customization_controller.dart';

void main() {
  group('CustomizationController', () {
    late ProviderContainer container;

    setUp(() => container = ProviderContainer());
    tearDown(() => container.dispose());

    test('starts with quantity 1 and no extras selected', () {
      final state = container.read(customizationControllerProvider('burger_classic'));
      expect(state.quantity, 1);
      expect(state.selectedExtraIds, isEmpty);
    });

    test('toggleExtra selects then deselects the same extra', () {
      final controller = container.read(customizationControllerProvider('burger_classic').notifier);

      controller.toggleExtra('extra_cheese');
      expect(
        container.read(customizationControllerProvider('burger_classic')).selectedExtraIds,
        {'extra_cheese'},
      );

      controller.toggleExtra('extra_cheese');
      expect(
        container.read(customizationControllerProvider('burger_classic')).selectedExtraIds,
        isEmpty,
      );
    });

    test('increment/decrement adjust quantity, never below 1', () {
      final controller = container.read(customizationControllerProvider('burger_classic').notifier);

      controller.increment();
      controller.increment();
      expect(container.read(customizationControllerProvider('burger_classic')).quantity, 3);

      controller.decrement();
      expect(container.read(customizationControllerProvider('burger_classic')).quantity, 2);

      controller.decrement();
      controller.decrement();
      controller.decrement();
      expect(container.read(customizationControllerProvider('burger_classic')).quantity, 1);
    });

    test('different product ids get independent state', () {
      container.read(customizationControllerProvider('burger_classic').notifier).toggleExtra('extra_cheese');

      final otherState = container.read(customizationControllerProvider('combo_classic'));
      expect(otherState.selectedExtraIds, isEmpty);
    });
  });
}
