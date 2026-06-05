import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// LIGHT COLORS
// ─────────────────────────────────────────────────────────────────────────────
class AppColors {
  AppColors._();

  // Brand blues
  static const Color primary = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF1D4ED8);
  static const Color primaryLight = Color(0xFFDFF0FF);
  static const Color secondary = Color(0xFF93C5FD);

  // Backgrounds (light)
  static const Color bg = Color(0xFFF5F9FF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFEFF6FF);

  // Text (light)
  static const Color text = Color(0xFF0F172A);
  static const Color textSecond = Color(0xFF475569);
  static const Color muted = Color(0xFF94A3B8);

  // Borders
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderFocus = Color(0xFF3B82F6);

  // Semantic
  static const Color success = Color(0xFF16A34A);
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color error = Color(0xFFDC2626);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color warning = Color(0xFFD97706);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color info = Color(0xFF0284C7);
  static const Color infoLight = Color(0xFFE0F2FE);

  // Shadows
  static const Color shadow = Color(0x0F3B82F6);

  // Legacy aliases
  static const Color amber = primary;
  static const Color amberDim = primaryLight;
  static const Color amberGlow = shadow;
  static const Color card = surface;
  static const Color cardElevated = surface;
  static const Color successDim = successLight;
  static const Color errorDim = errorLight;
  static const Color infoDim = infoLight;
  static const Color textSecondary = textSecond;
}

// ─────────────────────────────────────────────────────────────────────────────
// DARK COLORS
// ─────────────────────────────────────────────────────────────────────────────
class AppDarkColors {
  AppDarkColors._();

  // Brand
  static const Color primary = Color(0xFF60A5FA);
  static const Color primaryDark = Color(0xFF3B82F6);
  static const Color primaryLight = Color(0xFF1E3A5F);
  static const Color secondary = Color(0xFF93C5FD);

  // Backgrounds (dark)
  static const Color bg = Color(0xFF0B1120);
  static const Color surface = Color(0xFF131D2E);
  static const Color surfaceAlt = Color(0xFF1A2740);

  // Text (dark)
  static const Color text = Color(0xFFF1F5F9);
  static const Color textSecond = Color(0xFF94A3B8);
  static const Color muted = Color(0xFF64748B);

  // Borders
  static const Color border = Color(0xFF1E2D40);
  static const Color borderFocus = Color(0xFF60A5FA);

  // Semantic
  static const Color success = Color(0xFF4ADE80);
  static const Color successLight = Color(0xFF14532D);
  static const Color error = Color(0xFFF87171);
  static const Color errorLight = Color(0xFF7F1D1D);
  static const Color warning = Color(0xFFFBBF24);
  static const Color warningLight = Color(0xFF78350F);
  static const Color info = Color(0xFF38BDF8);
  static const Color infoLight = Color(0xFF0C4A6E);
}

class AppPalette {
  final Color primary;
  final Color primaryDark;
  final Color primaryLight;
  final Color secondary;
  final Color bg;
  final Color surface;
  final Color surfaceAlt;
  final Color text;
  final Color textSecond;
  final Color muted;
  final Color border;
  final Color borderFocus;
  final Color success;
  final Color successLight;
  final Color error;
  final Color errorLight;
  final Color warning;
  final Color warningLight;
  final Color info;
  final Color infoLight;
  final Color shadow;
  final bool isDark;

  const AppPalette({
    required this.primary,
    required this.primaryDark,
    required this.primaryLight,
    required this.secondary,
    required this.bg,
    required this.surface,
    required this.surfaceAlt,
    required this.text,
    required this.textSecond,
    required this.muted,
    required this.border,
    required this.borderFocus,
    required this.success,
    required this.successLight,
    required this.error,
    required this.errorLight,
    required this.warning,
    required this.warningLight,
    required this.info,
    required this.infoLight,
    required this.shadow,
    required this.isDark,
  });

  static const light = AppPalette(
    primary: AppColors.primary,
    primaryDark: AppColors.primaryDark,
    primaryLight: AppColors.primaryLight,
    secondary: AppColors.secondary,
    bg: AppColors.bg,
    surface: AppColors.surface,
    surfaceAlt: AppColors.surfaceAlt,
    text: AppColors.text,
    textSecond: AppColors.textSecond,
    muted: AppColors.muted,
    border: AppColors.border,
    borderFocus: AppColors.borderFocus,
    success: AppColors.success,
    successLight: AppColors.successLight,
    error: AppColors.error,
    errorLight: AppColors.errorLight,
    warning: AppColors.warning,
    warningLight: AppColors.warningLight,
    info: AppColors.info,
    infoLight: AppColors.infoLight,
    shadow: AppColors.shadow,
    isDark: false,
  );

  static const dark = AppPalette(
    primary: AppDarkColors.primary,
    primaryDark: AppDarkColors.primaryDark,
    primaryLight: AppDarkColors.primaryLight,
    secondary: AppDarkColors.secondary,
    bg: AppDarkColors.bg,
    surface: AppDarkColors.surface,
    surfaceAlt: AppDarkColors.surfaceAlt,
    text: AppDarkColors.text,
    textSecond: AppDarkColors.textSecond,
    muted: AppDarkColors.muted,
    border: AppDarkColors.border,
    borderFocus: AppDarkColors.borderFocus,
    success: AppDarkColors.success,
    successLight: AppDarkColors.successLight,
    error: AppDarkColors.error,
    errorLight: AppDarkColors.errorLight,
    warning: AppDarkColors.warning,
    warningLight: AppDarkColors.warningLight,
    info: AppDarkColors.info,
    infoLight: AppDarkColors.infoLight,
    shadow: Color(0x1A000000),
    isDark: true,
  );
}

extension AppPaletteBuildContext on BuildContext {
  AppPalette get palette => Theme.of(this).brightness == Brightness.dark
      ? AppPalette.dark
      : AppPalette.light;
}
