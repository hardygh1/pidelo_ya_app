import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../theme/app_colors.dart';
import '../utils/currency_formatter.dart';

/// Subtotal / tax / total breakdown shown on the cart screen.
class PriceSummary extends StatelessWidget {
  const PriceSummary({
    super.key,
    required this.subtotal,
    required this.tax,
    required this.total,
    required this.subtotalLabel,
    required this.taxLabel,
    required this.totalLabel,
  });

  final double subtotal;
  final double tax;
  final double total;
  final String subtotalLabel;
  final String taxLabel;
  final String totalLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        _Row(label: subtotalLabel, value: subtotal, style: textTheme.bodyLarge),
        const SizedBox(height: AppSpacing.xs),
        _Row(label: taxLabel, value: tax, style: textTheme.bodyLarge),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Divider(),
        ),
        _Row(
          label: totalLabel,
          value: total,
          style: textTheme.titleLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value, this.style});

  final String label;
  final double value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(CurrencyFormatter.format(value), style: style),
      ],
    );
  }
}
