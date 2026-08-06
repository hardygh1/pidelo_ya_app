import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/mock/repository_providers.dart';
import '../../../shared/models/product.dart';

/// Holds the current text typed into the categories screen's search bar.
class SearchQueryController extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String value) => state = value;

  void clear() => state = '';
}

final searchQueryProvider = NotifierProvider<SearchQueryController, String>(
  SearchQueryController.new,
);

/// Search results for the current [searchQueryProvider] value; empty
/// (not loading) when the query is blank.
final searchResultsProvider = FutureProvider<List<Product>>((ref) async {
  final query = ref.watch(searchQueryProvider);
  if (query.trim().isEmpty) return const [];
  final repository = ref.watch(catalogRepositoryProvider);
  return repository.searchProducts(query);
});
