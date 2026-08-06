import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../shared/models/enums.dart';
import '../../shared/models/product.dart';
import '../constants/app_radius.dart';
import '../constants/app_sizes.dart';
import '../constants/app_spacing.dart';
import '../theme/app_colors.dart';
import '../utils/currency_formatter.dart';
import 'app_network_image.dart';
import 'pressable_scale.dart';

/// A menu item row/card: image, name, description, price, optional
/// POPULAR/NUEVO tag, and an "Agregar" action. Renders a disabled, greyed
/// "AGOTADO" state when [Product.status] is [ProductStatus.soldOut].
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.addLabel,
    required this.popularLabel,
    required this.newLabel,
    required this.soldOutLabel,
  });

  final Product product;
  final VoidCallback onTap;
  final String addLabel;
  final String popularLabel;
  final String newLabel;
  final String soldOutLabel;

  bool get _isSoldOut => product.status == ProductStatus.soldOut;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return PressableScale(
      enabled: !_isSoldOut,
      onTap: onTap,
      child: Opacity(
        opacity: _isSoldOut ? 0.55 : 1,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.xs),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  AppNetworkImage(
                    url: product.imageUrl,
                    height: AppSizes.productImageHeight * 0.6,
                    width: AppSizes.productImageHeight * 0.6,
                  ),
                  if (product.isPopular || product.isNew)
                    Positioned(
                      left: 4,
                      top: 4,
                      child: _Tag(
                        label: product.isPopular ? popularLabel : newLabel,
                        color: product.isPopular ? AppColors.primary : AppColors.success,
                      ),
                    ),
                ],
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name, style: textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      product.description,
                      style: textTheme.bodyMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Text(
                          CurrencyFormatter.format(product.price),
                          style: textTheme.titleMedium?.copyWith(color: AppColors.primary),
                        ),
                        const Spacer(),
                        _AddButton(
                          label: _isSoldOut ? soldOutLabel : addLabel,
                          enabled: !_isSoldOut,
                          onTap: onTap,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(AppRadius.sm)),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.label, required this.enabled, required this.onTap});

  final String label;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      enabled: enabled,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: enabled ? AppColors.primary : AppColors.disabled,
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

/// Small animated "+1" burst shown briefly after a product is added to the
/// cart, layered above the triggering widget by the caller.
class AddedToCartBurst extends StatelessWidget {
  const AddedToCartBurst({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.check_circle, color: AppColors.success, size: 28)
        .animate()
        .scale(duration: 220.ms, curve: Curves.easeOut)
        .fadeOut(delay: 500.ms, duration: 300.ms);
  }
}
