import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/connexion/offline_screen.dart';

void main() {
  testWidgets('displays offline message and progress indicator', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        builder: (_, child) => const MaterialApp(home: OfflineScreen()),
      ),
    );

    expect(find.text('Pas de connexion internet'), findsOneWidget);
    expect(
      find.textContaining('Vérifie ta connexion internet'),
      findsOneWidget,
    );
    expect(find.textContaining('disparaîtra automatiquement'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.byIcon(Icons.wifi_off_rounded), findsOneWidget);
  });

  testWidgets('system back does not pop the offline route', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        builder: (_, child) => const MaterialApp(home: OfflineScreen()),
      ),
    );

    // PopScope(canPop: false) prevents popping via system back.
    expect(
      find.byWidgetPredicate(
        (widget) => widget is PopScope && widget.canPop == false,
      ),
      findsOneWidget,
    );
    expect(find.byType(OfflineScreen), findsOneWidget);
  });
}
