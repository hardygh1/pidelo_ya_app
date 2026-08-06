import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../routing/route_paths.dart';
import '../../../order/application/order_controller.dart';

/// Screen 9: payment-success confirmation with the generated order number.
class PaymentSuccessScreen extends ConsumerWidget {
  const PaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final order = ref.watch(orderControllerProvider);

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
                  const _SuccessCheck(),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    ref.tr('success.title'),
                    style: textTheme.headlineLarge,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 200.ms, duration: 320.ms),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    ref.tr('success.orderNumberLabel'),
                    style: textTheme.bodyLarge,
                  ).animate().fadeIn(delay: 320.ms, duration: 320.ms),
                  Text(
                    order?.displayNumber ?? '#---',
                    style: textTheme.displayLarge?.copyWith(color: AppColors.primary, fontSize: 56),
                  ).animate().fadeIn(delay: 400.ms, duration: 320.ms).scale(
                        delay: 400.ms,
                        duration: 320.ms,
                        begin: const Offset(0.85, 0.85),
                        end: const Offset(1, 1),
                        curve: Curves.easeOut,
                      ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.schedule, color: AppColors.textSecondary),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          ref.tr('success.preparing'),
                          style: textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 480.ms, duration: 320.ms),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    label: ref.tr('success.finish'),
                    onPressed: () => context.push(RoutePaths.thankYou),
                  ).animate().fadeIn(delay: 560.ms, duration: 320.ms),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SuccessCheck extends StatelessWidget {
  const _SuccessCheck();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          for (final dot in _confettiSpecs) _ConfettiDot(spec: dot),
          Container(
            width: 96,
            height: 96,
            decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
            child: const Icon(Icons.check, color: Colors.white, size: 56),
          )
              .animate()
              .scale(
                duration: 420.ms,
                curve: Curves.elasticOut,
                begin: const Offset(0.3, 0.3),
                end: const Offset(1, 1),
              )
              .fadeIn(duration: 200.ms),
        ],
      ),
    );
  }
}

class _ConfettiSpec {
  const _ConfettiSpec(this.dx, this.dy, this.color, this.delayMs);
  final double dx;
  final double dy;
  final Color color;
  final int delayMs;
}

const _confettiSpecs = [
  _ConfettiSpec(-60, -60, AppColors.primary, 250),
  _ConfettiSpec(60, -50, AppColors.secondary, 320),
  _ConfettiSpec(-70, 40, AppColors.secondary, 400),
  _ConfettiSpec(70, 50, AppColors.primary, 280),
  _ConfettiSpec(0, -75, AppColors.success, 360),
];

class _ConfettiDot extends StatelessWidget {
  const _ConfettiDot({required this.spec});

  final _ConfettiSpec spec;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(spec.dx, spec.dy),
      child: Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(color: spec.color, borderRadius: BorderRadius.circular(3)),
      )
          .animate()
          .fadeIn(delay: Duration(milliseconds: spec.delayMs), duration: 250.ms)
          .scale(
            delay: Duration(milliseconds: spec.delayMs),
            duration: 250.ms,
            begin: const Offset(0, 0),
            end: const Offset(1, 1),
          )
          .then()
          .fadeOut(delay: 900.ms, duration: 400.ms),
    );
  }
}
