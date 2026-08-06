import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../routing/route_paths.dart';
import '../../../authentication/application/customer_controller.dart';
import '../../../authentication/application/name_entry_controller.dart';
import '../../../authentication/application/phone_entry_controller.dart';
import '../../../cart/application/cart_controller.dart';
import '../../../checkout/application/checkout_controller.dart';
import '../../application/order_controller.dart';

/// Screen 10: closes the loop and resets all session state for the next
/// customer.
class ThankYouScreen extends ConsumerWidget {
  const ThankYouScreen({super.key});

  void _onNewOrder(BuildContext context, WidgetRef ref) {
    ref.read(customerControllerProvider.notifier).reset();
    ref.read(phoneEntryControllerProvider.notifier).reset();
    ref.read(nameEntryControllerProvider.notifier).reset();
    ref.read(cartControllerProvider.notifier).clear();
    ref.read(checkoutControllerProvider.notifier).reset();
    ref.read(orderControllerProvider.notifier).reset();
    context.go(RoutePaths.welcome);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite, color: AppColors.primary, size: 72)
                      .animate()
                      .fadeIn(duration: 320.ms)
                      .scale(
                        duration: 320.ms,
                        curve: Curves.easeOut,
                        begin: const Offset(0.7, 0.7),
                        end: const Offset(1, 1),
                      ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    ref.tr('thankYou.title'),
                    style: textTheme.headlineLarge,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 120.ms, duration: 320.ms),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    ref.tr('thankYou.body'),
                    style: textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 220.ms, duration: 320.ms),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    label: ref.tr('thankYou.newOrder'),
                    onPressed: () => _onNewOrder(context, ref),
                  ).animate().fadeIn(delay: 320.ms, duration: 320.ms),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
