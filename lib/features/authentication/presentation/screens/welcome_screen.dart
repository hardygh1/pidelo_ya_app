import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/localization/language_controller.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/secondary_button.dart';
import '../../../../routing/route_paths.dart';

/// Screen 1: brand intro, "Comenzar pedido" / "Consultar pedido" entry
/// points, language switch and a help affordance.
class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  static const _heroImageUrl =
      'https://images.unsplash.com/photo-1571091718767-18b5b1457add?auto=format&fit=crop&w=1200&q=80';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(languageControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
              child: Column(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _Brand(tagline: ref.tr('welcome.tagline'))
                            .animate()
                            .fadeIn(duration: 420.ms)
                            .slideY(begin: -0.15, end: 0, duration: 420.ms, curve: Curves.easeOut),
                        const SizedBox(height: AppSpacing.lg),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadius.xl),
                          child: AppNetworkImage(
                            url: _heroImageUrl,
                            height: 220,
                            width: double.infinity,
                            borderRadius: BorderRadius.circular(AppRadius.xl),
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 120.ms, duration: 420.ms)
                            .scale(
                              begin: const Offset(0.92, 0.92),
                              end: const Offset(1, 1),
                              delay: 120.ms,
                              duration: 420.ms,
                              curve: Curves.easeOut,
                            ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      PrimaryButton(
                        label: ref.tr('welcome.startOrder'),
                        icon: Icons.shopping_bag_outlined,
                        onPressed: () => context.push(RoutePaths.phone),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SecondaryButton(
                        label: ref.tr('welcome.trackOrder'),
                        icon: Icons.receipt_long_outlined,
                        onPressed: () => context.push(RoutePaths.trackOrder),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _LanguageSwitch(
                            language: language,
                            onTap: () => ref.read(languageControllerProvider.notifier).toggle(),
                          ),
                          _HelpButton(
                            label: ref.tr('welcome.help'),
                            onTap: () => AppDialog.show(
                              context,
                              title: ref.tr('welcome.helpTitle'),
                              message: ref.tr('welcome.helpBody'),
                              actionLabel: ref.tr('common.close'),
                              icon: Icons.support_agent,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ).animate().fadeIn(delay: 220.ms, duration: 380.ms),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand({required this.tagline});

  final String tagline;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lunch_dining, color: AppColors.primary, size: 44),
            const SizedBox(width: 8),
            Text(
              'SABORÉ',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(color: AppColors.primary),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          tagline,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(letterSpacing: 1.2),
        ),
      ],
    );
  }
}

class _LanguageSwitch extends StatelessWidget {
  const _LanguageSwitch({required this.language, required this.onTap});

  final AppLanguage language;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.language, size: 20, color: AppColors.textSecondary),
            const SizedBox(width: 6),
            Text(language.label, style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
      ),
    );
  }
}

class _HelpButton extends StatelessWidget {
  const _HelpButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.headset_mic_outlined, size: 20, color: AppColors.textSecondary),
            const SizedBox(width: 6),
            Text(label, style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
      ),
    );
  }
}
