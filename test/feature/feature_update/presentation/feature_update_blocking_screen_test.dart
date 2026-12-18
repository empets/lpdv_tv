import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/page/feature_update_blocking_screen.dart';

void main() {
  const update = FeatureUpdate(
    id: 'feature-1',
    title: 'Mise à jour requise',
    description: 'Cette version doit être installée.',
    isRequired: true,
  );

  Future<NavigatorState> pumpApp(
    WidgetTester tester, {
    required VoidCallback onAction,
  }) async {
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
        FeatureUpdateBlockingRoute(update: update, onAction: onAction),
      ),
    );
    await tester.pumpAndSettle();
    return navigatorKey.currentState!;
  }

  testWidgets('pushes an opaque route above the app content', (tester) async {
    await pumpApp(tester, onAction: () {});

    expect(find.byType(FeatureUpdateBlockingScreen), findsOneWidget);
    expect(find.text('contenu de l app'), findsNothing);
    expect(find.text('Mise à jour requise'), findsOneWidget);
    expect(find.text('Cette version doit être installée.'), findsOneWidget);
  });

  testWidgets('the system back does not pop the route', (tester) async {
    final navigator = await pumpApp(tester, onAction: () {});

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(FeatureUpdateBlockingScreen), findsOneWidget);
    expect(navigator.canPop(), isTrue);
  });

  testWidgets('offers a single action button which calls the callback', (
    tester,
  ) async {
    var calls = 0;
    await pumpApp(tester, onAction: () => calls++);

    final buttons = find.descendant(
      of: find.byType(FeatureUpdateBlockingScreen),
      matching: find.byWidgetPredicate(
        (widget) =>
            widget is TextButton ||
            widget is FilledButton ||
            widget is ElevatedButton ||
            widget is OutlinedButton,
      ),
    );
    expect(buttons, findsOneWidget);
    expect(find.text('Continuer'), findsOneWidget);

    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();

    expect(calls, 1);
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
    final route = FeatureUpdateBlockingRoute(update: update, onAction: () {});
    unawaited(navigatorKey.currentState!.push(route));
    await tester.pumpAndSettle();
    expect(find.byType(FeatureUpdateBlockingScreen), findsOneWidget);

    navigatorKey.currentState!.removeRoute(route);
    await tester.pumpAndSettle();

    expect(find.byType(FeatureUpdateBlockingScreen), findsNothing);
    expect(find.text('contenu de l app'), findsOneWidget);
  });
}
