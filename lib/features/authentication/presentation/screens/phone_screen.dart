import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_header.dart';
import '../../../../core/widgets/numeric_keyboard.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../routing/route_paths.dart';
import '../../application/customer_controller.dart';
import '../../application/phone_entry_controller.dart';

/// Screen 2: mobile-number entry via a large on-screen numeric keypad.
/// All input state lives in [phoneEntryControllerProvider] -- no
/// `setState`.
class PhoneScreen extends ConsumerWidget {
  const PhoneScreen({super.key});

  void _onContinue(BuildContext context, WidgetRef ref) {
    final controller = ref.read(phoneEntryControllerProvider.notifier);
    if (!controller.validate()) return;
    final digits = ref.read(phoneEntryControllerProvider).digits;
    ref.read(customerControllerProvider.notifier).setPhone(digits);
    context.push(RoutePaths.name);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final entryState = ref.watch(phoneEntryControllerProvider);
    final displayDigits = entryState.digits.padRight(AppConstants.phoneDigitLength, '·');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(onBack: () => context.pop()),
      body: SafeArea(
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
                  RichText(
                    text: TextSpan(
                      style: textTheme.headlineMedium,
                      children: [
                        TextSpan(text: ref.tr('phone.titlePrefix')),
                        TextSpan(
                          text: ref.tr('phone.titleHighlight'),
                          style: const TextStyle(color: AppColors.primary),
                        ),
                        TextSpan(text: ref.tr('phone.titleSuffix')),
                      ],
                    ),
                  ).animate().fadeIn(duration: 320.ms),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(
                        color: entryState.showError ? AppColors.error : AppColors.divider,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.phone_iphone, color: AppColors.textSecondary),
                        const SizedBox(width: 12),
                        Text(
                          entryState.digits.isEmpty ? ref.tr('phone.hint') : displayDigits,
                          style: textTheme.headlineMedium?.copyWith(
                            color:
                                entryState.digits.isEmpty ? AppColors.textSecondary : AppColors.textPrimary,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (entryState.showError) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      ref.tr('phone.errorInvalid'),
                      style: textTheme.bodyMedium?.copyWith(color: AppColors.error),
                    ).animate().shake(duration: 320.ms),
                  ],
                  const SizedBox(height: AppSpacing.xs),
                  Text(ref.tr('phone.helper'), style: textTheme.bodyMedium),
                  const Spacer(),
                  NumericKeyboard(
                    onDigit: (digit) => ref.read(phoneEntryControllerProvider.notifier).addDigit(digit),
                    onBackspace: () => ref.read(phoneEntryControllerProvider.notifier).backspace(),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  PrimaryButton(
                    label: ref.tr('common.continue'),
                    onPressed: () => _onContinue(context, ref),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.lock_outline, size: 16, color: AppColors.textSecondary),
                        const SizedBox(width: 6),
                        Text(ref.tr('phone.footerNote'), style: textTheme.bodyMedium),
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
