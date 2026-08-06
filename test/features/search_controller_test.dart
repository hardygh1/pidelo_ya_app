import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/features/catalog/application/search_controller.dart';

void main() {
  group('SearchQueryController / searchResultsProvider', () {
    late ProviderContainer container;

    setUp(() => container = ProviderContainer());
    tearDown(() => container.dispose());

    test('starts with an empty query', () {
      expect(container.read(searchQueryProvider), '');
    });

    test('empty query resolves to an empty result list without a loading state', () async {
      final results = await container.read(searchResultsProvider.future);
      expect(results, isEmpty);
    });

    test('setting a query returns matching products', () async {
      container.read(searchQueryProvider.notifier).setQuery('pollo');
      final results = await container.read(searchResultsProvider.future);
      expect(results, isNotEmpty);
    });

    test('clear resets the query', () {
      container.read(searchQueryProvider.notifier).setQuery('pollo');
      container.read(searchQueryProvider.notifier).clear();
      expect(container.read(searchQueryProvider), '');
    });
  });
}
