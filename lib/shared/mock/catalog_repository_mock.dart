import '../models/category.dart';
import '../models/product.dart';
import '../repositories/catalog_repository.dart';
import 'mock_categories.dart';
import 'mock_products.dart';

/// [CatalogRepository] backed by in-memory mock data, simulating network
/// latency with [Future.delayed]. Swap this for a REST implementation of
/// [CatalogRepository] once a backend exists -- no other code needs to
/// change.
class CatalogRepositoryMock implements CatalogRepository {
  static const _networkDelay = Duration(milliseconds: 600);

  @override
  Future<List<Category>> getCategories() async {
    await Future.delayed(_networkDelay);
    return MockCategories.all;
  }

  @override
  Future<List<Product>> getProductsByCategory(String categoryId) async {
    await Future.delayed(_networkDelay);
    return MockProducts.byCategory(categoryId);
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    await Future.delayed(_networkDelay);
    return MockProducts.search(query);
  }

  @override
  Future<Product> getProductById(String id) async {
    await Future.delayed(_networkDelay);
    return MockProducts.all.firstWhere(
      (product) => product.id == id,
      orElse: () => throw StateError('Product not found: $id'),
    );
  }
}
