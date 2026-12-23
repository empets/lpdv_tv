import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/cutome_widgets/widget_view.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';

void main() {
  Widget app(ThemeData theme, Widget child) => ScreenUtilInit(
    designSize: const Size(360, 690),
    builder: (_, _) => MaterialApp(
      theme: theme,
      home: Scaffold(body: child),
    ),
  );

  testWidgets('CustomRefreshIndicator uses the active surface color', (
    tester,
  ) async {
    for (final entry in {
      AppTheme.light: MyPalette.light.surface,
      AppTheme.dark: MyPalette.dark.surface,
    }.entries) {
      await tester.pumpWidget(
        app(
          entry.key,
          CustomRefreshIndicator(
            onRefresh: () async {},
            child: ListView(children: const [SizedBox(height: 800)]),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final indicator = tester.widget<RefreshIndicator>(
        find.byType(RefreshIndicator),
      );
      expect(indicator.backgroundColor, entry.value);
    }
  });

  testWidgets('CustomeCardWithTextAndIcon uses the active text color', (
    tester,
  ) async {
    for (final entry in {
      AppTheme.light: MyPalette.light.text,
      AppTheme.dark: MyPalette.dark.text,
    }.entries) {
      await tester.pumpWidget(
        app(
          entry.key,
          Center(
            child: CustomeCardWithTextAndIcon(
              text: 'Badge',
              backgroundColor: Colors.transparent,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final text = tester.widget<Text>(find.text('Badge'));
      expect(text.style?.color, entry.value);
    }
  });
}
