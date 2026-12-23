import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';

void main() {
  test('exposes brightness and theme tokens for both palettes', () {
    expect(MyPalette.light.brightness, Brightness.light);
    expect(MyPalette.light.isDark, isFalse);
    expect(MyPalette.dark.brightness, Brightness.dark);
    expect(MyPalette.dark.isDark, isTrue);

    for (final palette in [MyPalette.light, MyPalette.dark]) {
      expect(palette.surfaceAlt, isNotNull);
      expect(palette.shadow, isNotNull);
      expect(palette.divider, isNotNull);
      expect(palette.text, isNot(palette.surface));
      expect(palette.text, isNot(palette.canvas));
    }
  });

  testWidgets('resolves light and dark palettes in the tree', (tester) async {
    late MyPalette lightPalette;
    late MyPalette darkPalette;

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light(),
        home: Builder(
          builder: (context) {
            lightPalette = MyPalette.of(context);
            return const SizedBox();
          },
        ),
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: Builder(
          builder: (context) {
            darkPalette = MyPalette.of(context);
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(lightPalette.brightness, MyPalette.light.brightness);
    expect(lightPalette.canvas, MyPalette.light.canvas);
    expect(darkPalette.brightness, MyPalette.dark.brightness);
    expect(darkPalette.canvas, MyPalette.dark.canvas);
  });
}
