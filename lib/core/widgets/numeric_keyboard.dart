import 'package:flutter/material.dart';

import '../constants/app_radius.dart';
import '../constants/app_sizes.dart';
import '../theme/app_colors.dart';
import 'pressable_scale.dart';

/// Large on-screen numeric keypad (1-9, 0, backspace) for kiosk phone
/// entry. Purely presentational: callers own the text state.
class NumericKeyboard extends StatelessWidget {
  const NumericKeyboard({
    super.key,
    required this.onDigit,
    required this.onBackspace,
  });

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;

  static const _rows = [
    ['1', '2', '3'],
    ['4', '5', '6'],
    ['7', '8', '9'],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final row in _rows) ...[
          Row(
            children: [
              for (final digit in row) ...[
                Expanded(child: _Key(label: digit, onTap: () => onDigit(digit))),
                if (digit != row.last) const SizedBox(width: 12),
              ],
            ],
          ),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            const Expanded(child: SizedBox.shrink()),
            const SizedBox(width: 12),
            Expanded(child: _Key(label: '0', onTap: () => onDigit('0'))),
            const SizedBox(width: 12),
            Expanded(
              child: _Key(
                icon: Icons.backspace_outlined,
                onTap: onBackspace,
                filled: false,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Key extends StatelessWidget {
  const _Key({this.label, this.icon, required this.onTap, this.filled = true});

  final String? label;
  final IconData? icon;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        height: AppSizes.keyboardKeyHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: filled ? AppColors.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.divider),
        ),
        child: label != null
            ? Text(label!, style: Theme.of(context).textTheme.headlineMedium)
            : Icon(icon, size: AppSizes.iconMedium, color: AppColors.textSecondary),
      ),
    );
  }
}
