import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('light theme uses the light palette', (tester) async {
    final theme = AppTheme.light;

    expect(theme.brightness, Brightness.light);
    expect(theme.scaffoldBackgroundColor, MyPalette.light.canvas);
    expect(theme.colorScheme.surface, MyPalette.light.surface);
    expect(theme.colorScheme.onSurface, MyPalette.light.text);
    expect(theme.colorScheme.outline, MyPalette.light.border);
    expect(theme.appBarTheme.backgroundColor, MyPalette.light.canvas);
    expect(theme.appBarTheme.foregroundColor, MyPalette.light.text);
    expect(theme.bottomSheetTheme.backgroundColor, MyPalette.light.surface);
    expect(theme.dialogTheme.backgroundColor, MyPalette.light.surface);
    expect(theme.inputDecorationTheme.fillColor, MyPalette.light.surfaceAlt);
    expect(theme.cardTheme.color, MyPalette.light.surface);
    expect(theme.dividerTheme.color, MyPalette.light.divider);
    expect(
      theme.appBarTheme.systemOverlayStyle?.statusBarIconBrightness,
      Brightness.dark,
    );
  });

  testWidgets('dark theme uses the dark palette', (tester) async {
    final theme = AppTheme.dark;

    expect(theme.brightness, Brightness.dark);
    expect(theme.scaffoldBackgroundColor, MyPalette.dark.canvas);
    expect(theme.colorScheme.surface, MyPalette.dark.surface);
    expect(theme.colorScheme.onSurface, MyPalette.dark.text);
    expect(theme.colorScheme.outline, MyPalette.dark.border);
    expect(theme.appBarTheme.backgroundColor, MyPalette.dark.canvas);
    expect(theme.appBarTheme.foregroundColor, MyPalette.dark.text);
    expect(theme.bottomSheetTheme.backgroundColor, MyPalette.dark.surface);
    expect(theme.dialogTheme.backgroundColor, MyPalette.dark.surface);
    expect(theme.inputDecorationTheme.fillColor, MyPalette.dark.surfaceAlt);
    expect(theme.cardTheme.color, MyPalette.dark.surface);
    expect(theme.dividerTheme.color, MyPalette.dark.divider);
    expect(
      theme.appBarTheme.systemOverlayStyle?.statusBarIconBrightness,
      Brightness.light,
    );
  });

  testWidgets('component themes follow the active theme', (tester) async {
    final theme = AppTheme.dark;

    expect(
      theme.bottomNavigationBarTheme.backgroundColor,
      MyPalette.dark.canvas,
    );
    expect(theme.listTileTheme.textColor, MyPalette.dark.text);
    expect(
      theme.radioTheme.fillColor?.resolve({WidgetState.selected}),
      MyColors.primaryOrange,
    );
    expect(
      theme.switchTheme.trackColor?.resolve({WidgetState.selected}),
      MyColors.primaryOrange,
    );
    expect(theme.snackBarTheme.contentTextStyle?.color, MyColors.primaryWhite);
  });
}
