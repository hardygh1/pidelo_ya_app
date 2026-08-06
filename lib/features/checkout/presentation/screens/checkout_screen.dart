import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_header.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/loading_overlay.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../routing/route_paths.dart';
import '../../../../shared/models/enums.dart';
import '../../../authentication/application/customer_controller.dart';
import '../../../cart/application/cart_controller.dart';
import '../../../order/application/order_controller.dart';
import '../../application/checkout_controller.dart';

/// Screen 8: simulated payment method selection + processing.
class CheckoutScreen extends ConsumerWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final checkoutState = ref.watch(checkoutControllerProvider);
    final total = ref.watch(cartTotalProvider);

    ref.listen(checkoutControllerProvider, (previous, next) async {
      if (next.status == CheckoutStatus.success) {
        final customer = ref.read(customerControllerProvider);
        if (customer == null) return;
        await ref.read(orderControllerProvider.notifier).placeOrder(
              customer: customer,
              items: ref.read(cartControllerProvider),
              subtotal: ref.read(cartSubtotalProvider),
              tax: ref.read(cartTaxProvider),
              total: ref.read(cartTotalProvider),
              paymentMethod: next.selectedMethod!,
            );
        ref.read(cartControllerProvider.notifier).clear();
        ref.read(checkoutControllerProvider.notifier).reset();
        if (context.mounted) context.push(RoutePaths.checkoutSuccess);
      } else if (next.status == CheckoutStatus.error) {
        if (context.mounted) {
          AppSnackBar.showError(context, ref.tr('checkout.errorTitle'));
        }
        ref.read(checkoutControllerProvider.notifier).reset();
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(onBack: () => context.pop()),
      body: Stack(
        children: [
          SafeArea(
            top: false,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: AppSpacing.sm),
                      Text(ref.tr('checkout.title'), style: textTheme.headlineMedium),
                      const SizedBox(height: AppSpacing.md),
                      _PaymentOption(
                        icon: Icons.contactless_outlined,
                        title: ref.tr('checkout.nfc'),
                        subtitle: ref.tr('checkout.nfcHint'),
                        onTap: () => ref
                            .read(checkoutControllerProvider.notifier)
                            .pay(method: PaymentMethod.nfc, amount: total),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _PaymentOption(
                        icon: Icons.credit_card,
                        title: ref.tr('checkout.chip'),
                        subtitle: ref.tr('checkout.chipHint'),
                        onTap: () => ref
                            .read(checkoutControllerProvider.notifier)
                            .pay(method: PaymentMethod.chip, amount: total),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _PaymentOption(
                        icon: Icons.qr_code_2,
                        title: ref.tr('checkout.qr'),
                        subtitle: ref.tr('checkout.qrHint'),
                        onTap: () => ref
                            .read(checkoutControllerProvider.notifier)
                            .pay(method: PaymentMethod.qr, amount: total),
                      ),
                      const Spacer(),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.lock_outline, size: 16, color: AppColors.textSecondary),
                            const SizedBox(width: 6),
                            Text(ref.tr('checkout.secureNote'), style: textTheme.bodyMedium),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (checkoutState.status == CheckoutStatus.processing)
            Positioned.fill(child: LoadingOverlay(message: ref.tr('checkout.processing'))),
        ],
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  const _PaymentOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.divider, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primary, size: 28),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
