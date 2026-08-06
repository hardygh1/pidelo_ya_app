import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/app_header.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/category_card.dart';
import '../../../../core/widgets/product_card.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../routing/route_paths.dart';
import '../../../authentication/application/customer_controller.dart';
import '../../../cart/application/cart_controller.dart';
import '../../application/categories_controller.dart';
import '../../application/search_controller.dart';

/// Screen 4: category grid, search, and the persistent cart header/footer.
class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final searchQuery = ref.watch(searchQueryProvider);
    final cartItemCount = ref.watch(cartItemCountProvider);
    final customerName = ref.watch(customerControllerProvider)?.name.split(' ').first ?? '';
    final isSearching = searchQuery.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(
        cartItemCount: cartItemCount,
        onCartTap: () => context.push(RoutePaths.cart),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (customerName.isNotEmpty) ...[
                Text(
                  ref.tr('categories.greeting', params: {'name': customerName}),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(ref.tr('categories.subtitle'), style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: AppSpacing.sm),
              ],
              AppSearchBar(
                hintText: ref.tr('categories.searchHint'),
                onChanged: (value) => ref.read(searchQueryProvider.notifier).setQuery(value),
              ),
              const SizedBox(height: AppSpacing.sm),
              Expanded(
                child: isSearching
                    ? _SearchResults(query: searchQuery)
                    : categoriesAsync.when(
                        loading: () => const LoadingView(),
                        error: (error, stack) => ErrorView(
                          title: ref.tr('common.errorTitle'),
                          subtitle: ref.tr('common.errorBody'),
                          retryLabel: ref.tr('common.retry'),
                          onRetry: () => ref.invalidate(categoriesProvider),
                        ),
                        data: (categories) {
                          if (categories.isEmpty) {
                            return EmptyView(title: ref.tr('categories.empty'));
                          }
                          return GridView.builder(
                            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: gridColumns(context),
                              mainAxisSpacing: AppSpacing.sm,
                              crossAxisSpacing: AppSpacing.sm,
                              childAspectRatio: 1.1,
                            ),
                            itemCount: categories.length,
                            itemBuilder: (context, index) {
                              final category = categories[index];
                              return CategoryCard(
                                category: category,
                                onTap: () => context.push(
                                  RoutePaths.productsPath(category.id),
                                  extra: category,
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppFooter(
        selectedIndex: 0,
        items: [
          AppFooterItem(icon: Icons.home_outlined, label: ref.tr('footer.home')),
          AppFooterItem(icon: Icons.local_offer_outlined, label: ref.tr('footer.promotions')),
          AppFooterItem(
            icon: Icons.receipt_long_outlined,
            label: ref.tr('footer.myOrder'),
            badgeCount: cartItemCount,
          ),
        ],
        onSelect: (index) {
          switch (index) {
            case 1:
              AppDialog.show(
                context,
                title: ref.tr('promotions.comingSoonTitle'),
                message: ref.tr('promotions.comingSoonBody'),
                actionLabel: ref.tr('common.close'),
                icon: Icons.local_offer_outlined,
              );
            case 2:
              context.push(RoutePaths.cart);
          }
        },
      ),
    );
  }
}

class _SearchResults extends ConsumerWidget {
  const _SearchResults({required this.query});

  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resultsAsync = ref.watch(searchResultsProvider);

    return resultsAsync.when(
      loading: () => const LoadingView(),
      error: (error, stack) => ErrorView(
        title: ref.tr('common.errorTitle'),
        subtitle: ref.tr('common.errorBody'),
        retryLabel: ref.tr('common.retry'),
        onRetry: () => ref.invalidate(searchResultsProvider),
      ),
      data: (products) {
        if (products.isEmpty) {
          return EmptyView(
            title: ref.tr('products.emptyTitle'),
            subtitle: ref.tr('products.emptySubtitle'),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          itemCount: products.length,
          separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.xs),
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              product: product,
              addLabel: ref.tr('products.add'),
              popularLabel: ref.tr('products.tagPopular'),
              newLabel: ref.tr('products.tagNew'),
              soldOutLabel: ref.tr('products.soldOut'),
              onTap: () => context.push(RoutePaths.customizePath(product.id), extra: product),
            );
          },
        );
      },
    );
  }
}
