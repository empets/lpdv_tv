import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/cutome_widgets/production_form_customer.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';

void main() {
  Widget app(ThemeData theme) => ScreenUtilInit(
    designSize: const Size(360, 690),
    builder: (_, _) => MaterialApp(
      theme: theme,
      home: const Scaffold(
        body: Padding(
          padding: EdgeInsets.all(16),
          child: ProductionFormCustomer(
            inputLabel: 'Email',
            textLabel: 'votre@email.com',
            errorText: null,
            msgError: '',
          ),
        ),
      ),
    ),
  );

  testWidgets('uses light palette tokens in light theme', (tester) async {
    await tester.pumpWidget(app(AppTheme.light));
    await tester.pump();

    final field = tester.widget<TextField>(
      find.descendant(
        of: find.byType(TextFormField),
        matching: find.byType(TextField),
      ),
    );
    expect(field.style?.color, MyPalette.light.text);
    expect(field.decoration?.fillColor, MyPalette.light.surfaceAlt);
  });

  testWidgets('uses dark palette tokens in dark theme', (tester) async {
    await tester.pumpWidget(app(AppTheme.dark));
    await tester.pump();

    final field = tester.widget<TextField>(
      find.descendant(
        of: find.byType(TextFormField),
        matching: find.byType(TextField),
      ),
    );
    expect(field.style?.color, MyPalette.dark.text);
    expect(field.decoration?.fillColor, MyPalette.dark.surfaceAlt);
  });
}
