import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';
import 'package:lpdv_tv/core/theme/app_theme_storage.dart';
import 'package:lpdv_tv/core/theme/theme_controller.dart';
import 'package:lpdv_tv/core/theme/theme_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('ThemeScope rebuilds dependents and switches MaterialApp theme', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final controller = ThemeController(storage: AppThemeStorage());
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      ThemeScope(
        controller: controller,
        child: ListenableBuilder(
          listenable: controller,
          builder: (_, _) => MaterialApp(
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: controller.themeMode,
            home: Builder(
              builder: (context) {
                final scopeMode = ThemeScope.maybeOf(context)?.themeMode;
                final brightness = Theme.of(context).brightness;
                return Scaffold(body: Text('$scopeMode|$brightness'));
              },
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('ThemeMode.system|Brightness.light'), findsOneWidget);

    await controller.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();
    expect(find.text('ThemeMode.dark|Brightness.dark'), findsOneWidget);

    await controller.setThemeMode(ThemeMode.light);
    await tester.pumpAndSettle();
    expect(find.text('ThemeMode.light|Brightness.light'), findsOneWidget);
  });
}
