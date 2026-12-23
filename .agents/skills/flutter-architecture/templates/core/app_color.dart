import 'package:flutter/material.dart';

/// Couleurs brutes de la marque (remplacer par la charte du projet).
abstract final class AppColors {
  static const primary = Color(0xFF3B82F6);
  static const primaryDark = Color(0xFF1D4ED8);
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFEF4444);

  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);

  static const lightBackground = Color(0xFFFFFFFF);
  static const lightSurface = Color(0xFFF9FAFB);
  static const lightText = Color(0xFF111827);
  static const lightMuted = Color(0xFF6B7280);
  static const lightBorder = Color(0xFFE5E7EB);

  static const darkBackground = Color(0xFF0B0B0F);
  static const darkSurface = Color(0xFF18181B);
  static const darkSurfaceAlt = Color(0xFF222226);
  static const darkText = Color(0xFFFAFAFA);
  static const darkMuted = Color(0xFFA1A1AA);
  static const darkBorder = Color(0xFF2E2E36);
}

/// Tokens de surface resolus selon le theme actif.
class AppPalette {
  const AppPalette(this.brightness);

  factory AppPalette.of(BuildContext context) =>
      AppPalette(Theme.of(context).brightness);

  final Brightness brightness;

  bool get isDark => brightness == Brightness.dark;

  Color get canvas => isDark ? AppColors.darkBackground : AppColors.lightBackground;
  Color get surface => isDark ? AppColors.darkSurface : AppColors.lightSurface;
  Color get surfaceAlt => isDark ? AppColors.darkSurfaceAlt : AppColors.lightBackground;
  Color get text => isDark ? AppColors.darkText : AppColors.lightText;
  Color get muted => isDark ? AppColors.darkMuted : AppColors.lightMuted;
  Color get border => isDark ? AppColors.darkBorder : AppColors.lightBorder;
  Color get shadow => isDark ? Colors.transparent : const Color(0x14000000);
}
