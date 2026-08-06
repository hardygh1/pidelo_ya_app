import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_header.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../shared/models/enums.dart';
import '../../../../shared/models/order.dart';
import '../../application/track_order_controller.dart';

/// Reachable from the welcome screen's "Consultar Pedido" button: look up
/// a previously placed order by its kiosk number.
class TrackOrderScreen extends ConsumerWidget {
  const TrackOrderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final state = ref.watch(trackOrderControllerProvider);
    final controller = ref.read(trackOrderControllerProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(title: ref.tr('trackOrder.title'), onBack: () => context.pop()),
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
                  Text(ref.tr('trackOrder.subtitle'), style: textTheme.bodyLarge),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          keyboardType: TextInputType.number,
                          style: textTheme.headlineMedium,
                          onChanged: controller.setQuery,
                          onSubmitted: (_) => controller.search(),
                          decoration: InputDecoration(
                            hintText: ref.tr('trackOrder.hint'),
                            prefixIcon: const Icon(Icons.tag),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  PrimaryButton(
                    label: ref.tr('trackOrder.search'),
                    icon: Icons.search,
                    onPressed: controller.search,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Expanded(child: _ResultArea(state: state)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultArea extends ConsumerWidget {
  const _ResultArea({required this.state});

  final TrackOrderState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!state.searched) {
      return EmptyView(
        title: ref.tr('trackOrder.emptyTitle'),
        subtitle: ref.tr('trackOrder.emptySubtitle'),
        icon: Icons.receipt_long_outlined,
      );
    }

    return state.result.when(
      loading: () => const LoadingView(),
      error: (error, stack) => ErrorView(
        title: ref.tr('common.errorTitle'),
        subtitle: ref.tr('common.errorBody'),
        retryLabel: ref.tr('common.retry'),
        onRetry: () => ref.read(trackOrderControllerProvider.notifier).search(),
      ),
      data: (order) {
        if (order == null) {
          return EmptyView(
            title: ref.tr('trackOrder.notFoundTitle'),
            subtitle: ref.tr('trackOrder.notFoundSubtitle'),
            icon: Icons.search_off,
          );
        }
        return _OrderStatusCard(order: order);
      },
    );
  }
}

class _OrderStatusCard extends ConsumerWidget {
  const _OrderStatusCard({required this.order});

  final Order order;

  String _statusLabel(WidgetRef ref, OrderStatus status) => switch (status) {
        OrderStatus.pending || OrderStatus.preparing => ref.tr('trackOrder.statusPreparing'),
        OrderStatus.ready => ref.tr('trackOrder.statusReady'),
        OrderStatus.completed => ref.tr('trackOrder.statusCompleted'),
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(order.displayNumber, style: textTheme.displayLarge?.copyWith(color: AppColors.primary)),
          const SizedBox(height: AppSpacing.xs),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Text(
              _statusLabel(ref, order.status),
              style: textTheme.labelMedium?.copyWith(color: AppColors.success),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          const Divider(),
          const SizedBox(height: AppSpacing.xs),
          for (final item in order.items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${item.quantity}x ${item.product.name}', style: textTheme.bodyLarge),
                  Text(CurrencyFormatter.format(item.lineTotal), style: textTheme.bodyLarge),
                ],
              ),
            ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOTAL', style: textTheme.titleMedium),
              Text(
                CurrencyFormatter.format(order.total),
                style: textTheme.titleMedium?.copyWith(color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
