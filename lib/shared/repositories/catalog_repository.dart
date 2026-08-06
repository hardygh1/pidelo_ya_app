import '../models/category.dart';
import '../models/product.dart';

/// Read access to the restaurant's menu. The mock implementation
/// ([CatalogRepositoryMock]) simulates network latency with
/// `Future.delayed`; a future REST implementation only needs to satisfy
/// this same contract for the UI to keep working unchanged.
abstract class CatalogRepository {
  Future<List<Category>> getCategories();

  Future<List<Product>> getProductsByCategory(String categoryId);

  Future<List<Product>> searchProducts(String query);

  Future<Product> getProductById(String id);
}
