import 'package:flutter/material.dart';

/// Raw brand palette for SABORÉ, inspired by Rappi's warm-orange identity.
///
/// Keep this file as the single source of truth for color values; widgets
/// should read colors from [AppTheme]/[ColorScheme] rather than this class
/// directly, except where a non-themeable raw value is required.
abstract final class AppColors {
  static const Color primary = Color(0xFFFF6B00);
  static const Color secondary = Color(0xFFFF8F3F);
  static const Color background = Color(0xFFF7F7F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF222222);
  static const Color textSecondary = Color(0xFF666666);
  static const Color success = Color(0xFF16A34A);
  static const Color error = Color(0xFFDC2626);

  static const Color divider = Color(0xFFE7E7E7);
  static const Color disabled = Color(0xFFBDBDBD);
  static const Color overlayScrim = Color(0x99000000);
}
