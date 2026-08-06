import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import 'pressable_scale.dart';

/// A secondary, outlined action button -- used next to a [PrimaryButton]
/// for lower-emphasis actions (e.g. "Consultar pedido", "Seguir comprando").
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      enabled: onPressed != null,
      onTap: onPressed,
      child: SizedBox(
        height: AppSizes.buttonHeightLarge,
        width: double.infinity,
        child: OutlinedButton(
          onPressed: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AppSizes.iconMedium),
                const SizedBox(width: 12),
              ],
              Flexible(
                child: Text(label, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
