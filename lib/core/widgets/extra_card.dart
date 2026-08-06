import 'package:flutter/material.dart';

import '../../shared/models/extra.dart';
import '../constants/app_radius.dart';
import '../constants/app_spacing.dart';
import '../theme/app_colors.dart';
import '../utils/currency_formatter.dart';
import 'pressable_scale.dart';

/// One row in the extras list on the customization screen: name, price,
/// and a toggle (checkmark when selected, "+" when not).
class ExtraCard extends StatelessWidget {
  const ExtraCard({
    super.key,
    required this.extra,
    required this.selected,
    required this.onToggle,
  });

  final Extra extra;
  final bool selected;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return PressableScale(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withValues(alpha: 0.08) : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: selected ? AppColors.primary : AppColors.divider, width: 1.5),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(extra.name, style: textTheme.titleMedium),
                  Text(
                    '+ ${CurrencyFormatter.format(extra.price)}',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            _ToggleIcon(selected: selected),
          ],
        ),
      ),
    );
  }
}

class _ToggleIcon extends StatelessWidget {
  const _ToggleIcon({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(color: selected ? AppColors.primary : AppColors.divider, width: 1.5),
      ),
      child: Icon(
        selected ? Icons.check : Icons.add,
        color: selected ? Colors.white : AppColors.textSecondary,
        size: 20,
      ),
    );
  }
}
