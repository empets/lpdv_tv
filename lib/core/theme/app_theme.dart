import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(MyPalette.light);
  static ThemeData get dark => _build(MyPalette.dark);

  static SystemUiOverlayStyle systemUiOverlayStyle(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final palette = isDark ? MyPalette.dark : MyPalette.light;
    return (isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
        .copyWith(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
          statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
          systemNavigationBarColor: palette.canvas,
          systemNavigationBarIconBrightness: isDark
              ? Brightness.light
              : Brightness.dark,
        );
  }

  static ThemeData _build(MyPalette palette) {
    final isDark = palette.isDark;
    final base = isDark ? ThemeData.dark() : ThemeData.light();
    final overlayStyle = systemUiOverlayStyle(palette.brightness);
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: MyColors.primaryOrange,
          brightness: palette.brightness,
        ).copyWith(
          primary: MyColors.primaryOrange,
          onPrimary: MyColors.primaryBlack,
          secondary: MyColors.primaryBlue,
          surface: palette.surface,
          onSurface: palette.text,
          outline: palette.border,
          error: MyColors.primaryRed,
        );
    final textTheme = GoogleFonts.robotoTextTheme(
      base.textTheme,
    ).apply(bodyColor: palette.text, displayColor: palette.text);
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: palette.border),
    );

    return base.copyWith(
      primaryColor: MyColors.primaryOrange,
      scaffoldBackgroundColor: palette.canvas,
      canvasColor: palette.canvas,
      cardColor: palette.surface,
      dividerColor: palette.divider,
      colorScheme: colorScheme,
      textTheme: textTheme,
      appBarTheme: AppBarThemeData(
        backgroundColor: palette.canvas,
        foregroundColor: palette.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: overlayStyle,
        iconTheme: IconThemeData(color: palette.text),
        titleTextStyle: GoogleFonts.roboto(
          color: palette.text,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: palette.canvas,
        selectedItemColor: MyColors.primaryOrange,
        unselectedItemColor: palette.muted,
        elevation: 0,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.surface,
        modalBackgroundColor: palette.surface,
        surfaceTintColor: Colors.transparent,
        dragHandleColor: palette.muted,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.surface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.roboto(
          color: palette.text,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        contentTextStyle: GoogleFonts.roboto(color: palette.text, fontSize: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: palette.surfaceAlt,
        hintStyle: GoogleFonts.roboto(color: palette.muted),
        labelStyle: GoogleFonts.roboto(color: palette.muted),
        errorStyle: GoogleFonts.roboto(color: MyColors.primaryRed),
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(
          borderSide: const BorderSide(color: MyColors.primaryOrange),
        ),
        errorBorder: inputBorder.copyWith(
          borderSide: const BorderSide(color: MyColors.primaryRed),
        ),
        focusedErrorBorder: inputBorder.copyWith(
          borderSide: const BorderSide(color: MyColors.primaryRed, width: 1.5),
        ),
        border: inputBorder,
      ),
      cardTheme: CardThemeData(
        color: palette.surface,
        surfaceTintColor: Colors.transparent,
        shadowColor: palette.shadow,
        elevation: isDark ? 0 : 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: palette.border),
        ),
      ),
      listTileTheme: ListTileThemeData(
        textColor: palette.text,
        iconColor: palette.text,
        tileColor: palette.surface,
        selectedColor: MyColors.primaryOrange,
      ),
      dividerTheme: DividerThemeData(
        color: palette.divider,
        thickness: 1,
        space: 1,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return MyColors.primaryBlack;
          }
          return palette.muted;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return MyColors.primaryOrange;
          }
          return palette.border;
        }),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return MyColors.primaryOrange;
          }
          return palette.muted;
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? palette.surfaceAlt : MyColors.text,
        contentTextStyle: GoogleFonts.roboto(color: MyColors.primaryWhite),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
