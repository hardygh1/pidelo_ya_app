import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/mock/repository_providers.dart';
import '../../../shared/models/category.dart';

/// Loads the menu categories via [CatalogRepository]. Exposed as an
/// [AsyncValue] so the categories screen gets Loading/Error/Data states
/// for free.
final categoriesProvider = FutureProvider<List<Category>>((ref) {
  final repository = ref.watch(catalogRepositoryProvider);
  return repository.getCategories();
});
