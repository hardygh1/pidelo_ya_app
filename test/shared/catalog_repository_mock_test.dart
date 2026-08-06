import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/shared/mock/catalog_repository_mock.dart';

void main() {
  late CatalogRepositoryMock repository;

  setUp(() => repository = CatalogRepositoryMock());

  group('CatalogRepositoryMock', () {
    test('getCategories returns the five seeded categories', () async {
      final categories = await repository.getCategories();
      expect(categories.map((c) => c.id), containsAll(['combos', 'burgers', 'chicken', 'drinks', 'desserts']));
    });

    test('getProductsByCategory only returns products for that category', () async {
      final products = await repository.getProductsByCategory('burgers');
      expect(products, isNotEmpty);
      expect(products.every((p) => p.categoryId == 'burgers'), isTrue);
    });

    test('getProductsByCategory returns an empty list for an unknown category', () async {
      final products = await repository.getProductsByCategory('does-not-exist');
      expect(products, isEmpty);
    });

    test('searchProducts matches by name case-insensitively', () async {
      final results = await repository.searchProducts('clásica');
      expect(results.any((p) => p.id == 'burger_classic'), isTrue);
    });

    test('searchProducts matches by description', () async {
      final results = await repository.searchProducts('tocino');
      expect(results, isNotEmpty);
    });

    test('getProductById returns the matching product', () async {
      final product = await repository.getProductById('burger_classic');
      expect(product.name, 'Clásica');
    });

    test('getProductById throws for an unknown id', () async {
      await expectLater(repository.getProductById('nope'), throwsStateError);
    });
  });
}
