import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_header.dart';
import '../../../../core/widgets/custom_keyboard.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../routing/route_paths.dart';
import '../../application/name_entry_controller.dart';

/// Screen 3: customer name entry via a large on-screen QWERTY keyboard.
/// All input state lives in [nameEntryControllerProvider] -- no
/// `setState`.
class NameScreen extends ConsumerWidget {
  const NameScreen({super.key});

  Future<void> _onContinue(BuildContext context, WidgetRef ref) async {
    final proceed = await ref.read(nameEntryControllerProvider.notifier).submit();
    if (!context.mounted || !proceed) return;
    context.push(RoutePaths.categories);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final entryState = ref.watch(nameEntryControllerProvider);
    final controller = ref.read(nameEntryControllerProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(onBack: () => context.pop()),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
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
                        TextSpan(text: ref.tr('name.titlePrefix')),
                        TextSpan(
                          text: ref.tr('name.titleHighlight'),
                          style: const TextStyle(color: AppColors.primary),
                        ),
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
                        const Icon(Icons.person_outline, color: AppColors.textSecondary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            entryState.name.isEmpty ? ref.tr('name.hint') : entryState.name,
                            style: textTheme.headlineMedium?.copyWith(
                              color:
                                  entryState.name.isEmpty ? AppColors.textSecondary : AppColors.textPrimary,
                              fontSize: 24,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (entryState.showError) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      ref.tr('name.errorEmpty'),
                      style: textTheme.bodyMedium?.copyWith(color: AppColors.error),
                    ).animate().shake(duration: 320.ms),
                  ],
                  const Spacer(),
                  CustomKeyboard(
                    onKey: controller.addChar,
                    onBackspace: controller.backspace,
                    onSpace: controller.addSpace,
                    onAccept: () => _onContinue(context, ref),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  PrimaryButton(
                    label: ref.tr('common.continue'),
                    isLoading: entryState.isSubmitting,
                    onPressed: () => _onContinue(context, ref),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.lock_outline, size: 16, color: AppColors.textSecondary),
                        const SizedBox(width: 6),
                        Text(ref.tr('name.footerNote'), style: textTheme.bodyMedium),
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
