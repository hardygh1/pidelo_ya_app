import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import 'primary_button.dart';

/// Consistent, branded confirmation/info dialog. Prefer [AppDialog.show]
/// over calling [showDialog] directly so every dialog in the app matches.
class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.title,
    required this.message,
    required this.actionLabel,
    this.icon,
  });

  final String title;
  final String message;
  final String actionLabel;
  final IconData? icon;

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
    required String actionLabel,
    IconData? icon,
  }) {
    return showDialog(
      context: context,
      builder: (_) => AppDialog(
        title: title,
        message: message,
        actionLabel: actionLabel,
        icon: icon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 48, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: AppSpacing.sm),
            ],
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.md),
            PrimaryButton(
              label: actionLabel,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
