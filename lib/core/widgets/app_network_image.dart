import 'package:flutter/material.dart';

import '../constants/app_radius.dart';
import '../theme/app_colors.dart';

/// [Image.network] wrapper with a consistent skeleton-style loading state
/// and a graceful fallback icon on error -- simulates how a real
/// backend-delivered `imageUrl` will behave once a network layer exists.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final String url;
  final double? height;
  final double? width;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(AppRadius.md),
      child: Image.network(
        url,
        height: height,
        width: width,
        fit: fit,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return _placeholder(
            child: const Center(
              child: SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => _placeholder(
          child: const Icon(Icons.image_not_supported_outlined, color: AppColors.textSecondary, size: 32),
        ),
      ),
    );
  }

  Widget _placeholder({required Widget child}) {
    return Container(
      height: height,
      width: width,
      color: AppColors.divider.withValues(alpha: 0.4),
      child: child,
    );
  }
}
