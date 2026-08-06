import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_header.dart';
import '../../../../core/widgets/cart_item_tile.dart';
import '../../../../core/widgets/price_summary.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../routing/route_paths.dart';
import '../../application/cart_controller.dart';

/// Screen 7: cart review, quantity editing and totals before checkout.
class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(cartControllerProvider);
    final cartController = ref.read(cartControllerProvider.notifier);
    final subtotal = ref.watch(cartSubtotalProvider);
    final tax = ref.watch(cartTaxProvider);
    final total = ref.watch(cartTotalProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(
        title: ref.tr('cart.title'),
        onBack: () => context.pop(),
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: items.isEmpty
                ? EmptyView(
                    title: ref.tr('cart.emptyTitle'),
                    subtitle: ref.tr('cart.emptySubtitle'),
                    icon: Icons.shopping_bag_outlined,
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.only(top: AppSpacing.sm),
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return CartItemTile(
                                key: ValueKey(item.id),
                                item: item,
                                onIncrement: () => cartController.incrementQuantity(item.id),
                                onDecrement: () => cartController.decrementQuantity(item.id),
                                onRemove: () => cartController.removeItem(item.id),
                              );
                            },
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                          ),
                          child: Column(
                            children: [
                              PriceSummary(
                                subtotal: subtotal,
                                tax: tax,
                                total: total,
                                subtotalLabel: ref.tr('cart.subtotal'),
                                taxLabel: ref.tr('cart.tax'),
                                totalLabel: ref.tr('cart.total'),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              PrimaryButton(
                                label: ref.tr('cart.continueToPayment'),
                                onPressed: () => context.push(RoutePaths.checkout),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              TextButton.icon(
                                onPressed: () => context.pop(),
                                icon: const Icon(Icons.arrow_back, size: 18),
                                label: Text(ref.tr('cart.keepShopping')),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
