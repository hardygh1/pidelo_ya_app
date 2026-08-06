import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/mock/repository_providers.dart';
import '../../../shared/models/product.dart';

/// Loads products for a single category, keyed by `categoryId`.
final productsByCategoryProvider = FutureProvider.family<List<Product>, String>((ref, categoryId) {
  final repository = ref.watch(catalogRepositoryProvider);
  return repository.getProductsByCategory(categoryId);
});

/// Loads a single product by id, used by the customization screen.
final productByIdProvider = FutureProvider.family<Product, String>((ref, productId) {
  final repository = ref.watch(catalogRepositoryProvider);
  return repository.getProductById(productId);
});
