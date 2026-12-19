import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/app_version/presentation/page/app_version_blocking_screen.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester, VoidCallback onUpdate) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, child) => MaterialApp(
          navigatorKey: navigatorKey,
          home: const Scaffold(body: Text('contenu de l app')),
        ),
      ),
    );
    unawaited(
      navigatorKey.currentState!.push(
        AppVersionBlockingRoute(onUpdate: onUpdate),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('pushes an opaque route above the app content', (tester) async {
    await pumpApp(tester, () {});

    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);
    expect(find.text('contenu de l app'), findsNothing);
    expect(find.text(AppVersionBlockingScreen.titleText), findsOneWidget);
    expect(find.text(AppVersionBlockingScreen.messageText), findsOneWidget);
  });

  testWidgets('the system back does not pop the route', (tester) async {
    await pumpApp(tester, () {});

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);
  });

  testWidgets('offers a single action button which calls the callback', (
    tester,
  ) async {
    var calls = 0;
    await pumpApp(tester, () => calls++);

    final buttons = find.descendant(
      of: find.byType(AppVersionBlockingScreen),
      matching: find.byWidgetPredicate(
        (widget) =>
            widget is TextButton ||
            widget is FilledButton ||
            widget is ElevatedButton ||
            widget is OutlinedButton,
      ),
    );
    expect(buttons, findsOneWidget);
    expect(find.text('Mettre à jour'), findsOneWidget);

    await tester.tap(find.text('Mettre à jour'));
    await tester.pumpAndSettle();

    expect(calls, 1);
    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);
  });

  testWidgets('the route is removed programmatically', (tester) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, child) => MaterialApp(
          navigatorKey: navigatorKey,
          home: const Scaffold(body: Text('contenu de l app')),
        ),
      ),
    );
    final route = AppVersionBlockingRoute(onUpdate: () {});
    unawaited(navigatorKey.currentState!.push(route));
    await tester.pumpAndSettle();
    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);

    navigatorKey.currentState!.removeRoute(route);
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionBlockingScreen), findsNothing);
    expect(find.text('contenu de l app'), findsOneWidget);
  });
}
