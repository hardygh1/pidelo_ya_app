import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_header.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/extra_card.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../shared/models/product.dart';
import '../../../cart/application/cart_controller.dart';
import '../../application/product_customization_controller.dart';
import '../../application/products_controller.dart';

/// Screen 6: product customization -- extras, quantity, and a live price
/// that updates as the customer picks options.
class ProductCustomizationScreen extends ConsumerWidget {
  const ProductCustomizationScreen({required this.productId, this.product, super.key});

  final String productId;
  final Product? product;

  void _onAddToCart(BuildContext context, WidgetRef ref, Product resolvedProduct) {
    final customizationState = ref.read(customizationControllerProvider(productId));
    final selectedExtras = resolvedProduct.extras
        .where((extra) => customizationState.selectedExtraIds.contains(extra.id))
        .toList();

    ref.read(cartControllerProvider.notifier).addItem(
          product: resolvedProduct,
          selectedExtras: selectedExtras,
          quantity: customizationState.quantity,
        );

    AppSnackBar.showSuccess(context, '${resolvedProduct.name} ${ref.tr('products.add').toLowerCase()}d');
    context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (product != null) {
      return _CustomizationBody(productId: productId, product: product!, onAddToCart: _onAddToCart);
    }

    final productAsync = ref.watch(productByIdProvider(productId));
    return Scaffold(
      appBar: AppHeader(onBack: () => context.pop()),
      backgroundColor: AppColors.background,
      body: productAsync.when(
        loading: () => const LoadingView(),
        error: (error, stack) => ErrorView(
          title: ref.tr('common.errorTitle'),
          subtitle: ref.tr('common.errorBody'),
          retryLabel: ref.tr('common.retry'),
          onRetry: () => ref.invalidate(productByIdProvider(productId)),
        ),
        data: (loadedProduct) => _CustomizationBody(
          productId: productId,
          product: loadedProduct,
          onAddToCart: _onAddToCart,
        ),
      ),
    );
  }
}

class _CustomizationBody extends ConsumerWidget {
  const _CustomizationBody({
    required this.productId,
    required this.product,
    required this.onAddToCart,
  });

  final String productId;
  final Product product;
  final void Function(BuildContext, WidgetRef, Product) onAddToCart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final customizationState = ref.watch(customizationControllerProvider(productId));
    final controller = ref.read(customizationControllerProvider(productId).notifier);

    final selectedExtras = product.extras
        .where((extra) => customizationState.selectedExtraIds.contains(extra.id))
        .toList();
    final unitPrice =
        product.price + selectedExtras.fold<double>(0, (sum, extra) => sum + extra.price);
    final totalPrice = unitPrice * customizationState.quantity;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(title: product.name.toUpperCase(), onBack: () => context.pop()),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: AppNetworkImage(
                            url: product.imageUrl,
                            height: AppSizes.customizationImageSize,
                            width: AppSizes.customizationImageSize,
                            borderRadius: BorderRadius.circular(AppRadius.xl),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(product.description, style: textTheme.bodyLarge),
                        if (product.extras.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.md),
                          Text(ref.tr('customization.extrasTitle'), style: textTheme.titleLarge),
                          Text(ref.tr('customization.extrasSubtitle'), style: textTheme.bodyMedium),
                          const SizedBox(height: AppSpacing.sm),
                          for (final extra in product.extras) ...[
                            ExtraCard(
                              extra: extra,
                              selected: customizationState.selectedExtraIds.contains(extra.id),
                              onToggle: () => controller.toggleExtra(extra.id),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                          ],
                        ],
                        const SizedBox(height: AppSpacing.md),
                        Text(ref.tr('customization.quantity'), style: textTheme.titleLarge),
                        const SizedBox(height: AppSpacing.xs),
                        _QuantitySelector(
                          quantity: customizationState.quantity,
                          onIncrement: controller.increment,
                          onDecrement: controller.decrement,
                        ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.xs,
                    AppSpacing.md,
                    AppSpacing.sm,
                  ),
                  child: PrimaryButton(
                    label: ref.tr('customization.addToCart'),
                    trailing: Text(
                      CurrencyFormatter.format(totalPrice),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                    ),
                    onPressed: () => onAddToCart(context, ref, product),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  const _QuantitySelector({
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StepButton(icon: Icons.remove, onTap: onDecrement),
        SizedBox(
          width: 64,
          child: Text(
            '$quantity',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        _StepButton(icon: Icons.add, onTap: onIncrement),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        width: AppSizes.minTouchTarget,
        height: AppSizes.minTouchTarget,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.primary),
      ),
    );
  }
}
