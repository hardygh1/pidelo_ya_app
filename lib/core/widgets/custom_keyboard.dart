import 'package:flutter/material.dart';

import '../constants/app_radius.dart';
import '../constants/app_sizes.dart';
import '../theme/app_colors.dart';
import 'pressable_scale.dart';

/// Full on-screen QWERTY keyboard (with Ñ) for kiosk name entry, matching
/// the prototype's layout: three letter rows, then 123 / space / accept.
class CustomKeyboard extends StatelessWidget {
  const CustomKeyboard({
    super.key,
    required this.onKey,
    required this.onBackspace,
    required this.onSpace,
    required this.onAccept,
    this.acceptLabel = 'ACEPTAR',
  });

  final ValueChanged<String> onKey;
  final VoidCallback onBackspace;
  final VoidCallback onSpace;
  final VoidCallback onAccept;
  final String acceptLabel;

  static const _row1 = ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'];
  static const _row2 = ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L', 'Ñ'];
  static const _row3 = ['Z', 'X', 'C', 'V', 'B', 'N', 'M'];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _KeyRow(keys: _row1, onKey: onKey),
        const SizedBox(height: 10),
        _KeyRow(keys: _row2, onKey: onKey),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: _SpecialKey(
                icon: Icons.backspace_outlined,
                onTap: onBackspace,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(flex: 7, child: _KeyRow(keys: _row3, onKey: onKey)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: _SpecialKey(label: '123', onTap: () {}, muted: true),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 5,
              child: _SpecialKey(label: 'ESPACIO', onTap: onSpace),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: _SpecialKey(label: acceptLabel, onTap: onAccept, filled: true),
            ),
          ],
        ),
      ],
    );
  }
}

class _KeyRow extends StatelessWidget {
  const _KeyRow({required this.keys, required this.onKey});

  final List<String> keys;
  final ValueChanged<String> onKey;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final key in keys) ...[
          Expanded(child: _Key(label: key, onTap: () => onKey(key))),
          if (key != keys.last) const SizedBox(width: 6),
        ],
      ],
    );
  }
}

class _Key extends StatelessWidget {
  const _Key({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        height: AppSizes.keyboardKeyHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: AppColors.divider),
        ),
        child: Text(label, style: Theme.of(context).textTheme.titleLarge),
      ),
    );
  }
}

class _SpecialKey extends StatelessWidget {
  const _SpecialKey({
    this.label,
    this.icon,
    required this.onTap,
    this.filled = false,
    this.muted = false,
  });

  final String? label;
  final IconData? icon;
  final VoidCallback onTap;
  final bool filled;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final background = filled
        ? AppColors.primary
        : muted
            ? AppColors.divider.withValues(alpha: 0.5)
            : AppColors.surface;
    final foreground = filled ? Colors.white : AppColors.textPrimary;

    return PressableScale(
      onTap: onTap,
      child: Container(
        height: AppSizes.keyboardKeyHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: filled ? null : Border.all(color: AppColors.divider),
        ),
        child: label != null
            ? Text(
                label!,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: foreground),
              )
            : Icon(icon, color: foreground),
      ),
    );
  }
}
