import 'package:flutter/material.dart';

import 'app_color.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(
    const AppPalette(Brightness.light),
  );

  static ThemeData get dark => _build(
    const AppPalette(Brightness.dark),
  );

  static ThemeData _build(AppPalette palette) {
    final base = palette.isDark ? ThemeData.dark() : ThemeData.light();
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: palette.brightness,
    ).copyWith(
      primary: AppColors.primary,
      surface: palette.surface,
      onSurface: palette.text,
      outline: palette.border,
      error: AppColors.error,
    );

    return base.copyWith(
      scaffoldBackgroundColor: palette.canvas,
      canvasColor: palette.canvas,
      colorScheme: scheme,
      appBarTheme: AppBarTheme(
        backgroundColor: palette.canvas,
        foregroundColor: palette.text,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: palette.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: palette.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.surfaceAlt,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: palette.border),
        ),
      ),
    );
  }
}
