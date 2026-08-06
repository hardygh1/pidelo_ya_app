import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../constants/app_sizes.dart';
import '../theme/app_colors.dart';
import 'pressable_scale.dart';

/// Shared top bar: optional back button, title, and an optional cart
/// button with an item-count badge. Deliberately takes [cartItemCount] and
/// [onCartTap] as plain parameters rather than reading a provider, so it
/// stays reusable outside of any particular feature's state.
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({
    super.key,
    this.title,
    this.onBack,
    this.cartItemCount,
    this.onCartTap,
    this.actions,
  });

  final String? title;
  final VoidCallback? onBack;
  final int? cartItemCount;
  final VoidCallback? onCartTap;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            if (onBack != null)
              IconButton(
                iconSize: AppSizes.iconMedium,
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back),
              )
            else
              const SizedBox(width: AppSizes.minTouchTarget),
            Expanded(
              child: title == null
                  ? const SizedBox.shrink()
                  : Text(
                      title!,
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
            ...?actions,
            if (cartItemCount != null) _CartButton(count: cartItemCount!, onTap: onCartTap),
          ],
        ),
      ),
    );
  }
}

class _CartButton extends StatelessWidget {
  const _CartButton({required this.count, this.onTap});

  final int count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: AppSizes.minTouchTarget,
            height: AppSizes.minTouchTarget,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shopping_bag_outlined, color: AppColors.textPrimary),
          ),
          if (count > 0)
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                key: ValueKey(count),
                width: AppSizes.cartBadgeSize,
                height: AppSizes.cartBadgeSize,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$count',
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ).animate().scale(duration: 180.ms, curve: Curves.easeOut),
            ),
        ],
      ),
    );
  }
}
