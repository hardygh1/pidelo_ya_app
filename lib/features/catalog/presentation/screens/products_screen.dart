import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_header.dart';
import '../../../../core/widgets/product_card.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../routing/route_paths.dart';
import '../../../../shared/models/category.dart';
import '../../../cart/application/cart_controller.dart';
import '../../application/categories_controller.dart';
import '../../application/products_controller.dart';

/// Screen 5: product listing for a single category.
class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({required this.categoryId, this.category, super.key});

  final String categoryId;
  final Category? category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsByCategoryProvider(categoryId));
    final cartItemCount = ref.watch(cartItemCountProvider);
    final loadedCategories = ref.watch(categoriesProvider).valueOrNull ?? const <Category>[];
    String? categoryName = category?.name;
    if (categoryName == null) {
      for (final loaded in loadedCategories) {
        if (loaded.id == categoryId) {
          categoryName = loaded.name;
          break;
        }
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(
        title: categoryName?.toUpperCase(),
        onBack: () => context.pop(),
        cartItemCount: cartItemCount,
        onCartTap: () => context.push(RoutePaths.cart),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: productsAsync.when(
            loading: () => const LoadingView(),
            error: (error, stack) => ErrorView(
              title: ref.tr('common.errorTitle'),
              subtitle: ref.tr('common.errorBody'),
              retryLabel: ref.tr('common.retry'),
              onRetry: () => ref.invalidate(productsByCategoryProvider(categoryId)),
            ),
            data: (products) {
              if (products.isEmpty) {
                return EmptyView(
                  title: ref.tr('products.emptyTitle'),
                  subtitle: ref.tr('products.emptySubtitle'),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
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
          ),
        ),
      ),
    );
  }
}
