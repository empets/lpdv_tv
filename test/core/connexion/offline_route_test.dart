import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/connexion/connectivity_controller.dart';
import 'package:lpdv_tv/core/connexion/offline_screen.dart';

class FakeChecker {
  bool online;
  FakeChecker(this.online);
  Future<bool> call() async => online;
}

void main() {
  testWidgets('pushes offline route and keeps underlying route mounted', (
    tester,
  ) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        builder: (_, child) => MaterialApp(
          navigatorKey: navigatorKey,
          home: const OfflineScreen(),
        ),
      ),
    );
    await tester.pump();

    navigatorKey.currentState!.push(OfflineScreenRoute());
    await tester.pump();

    expect(find.byType(OfflineScreen), findsOneWidget);
    expect(find.byType(Scaffold), findsAtLeastNWidgets(1));
  });

  testWidgets('offline route is removed via removeRoute', (tester) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        builder: (_, child) => MaterialApp(
          navigatorKey: navigatorKey,
          home: const Scaffold(body: Text('contenu')),
        ),
      ),
    );
    await tester.pump();

    navigatorKey.currentState!.push(OfflineScreenRoute());
    await tester.pump();
    expect(find.byType(OfflineScreen), findsOneWidget);

    final offlineRoute = ModalRoute.of(
      tester.element(find.byType(OfflineScreen)),
    );
    navigatorKey.currentState!.removeRoute(offlineRoute!);
    await tester.pump();

    expect(find.byType(OfflineScreen), findsNothing);
  });

  testWidgets('controller goes online after initial check', (tester) async {
    final checker = FakeChecker(true);
    var notifications = 0;
    final controller = ConnectivityController(
      reachabilityChecker: checker.call,
      connectivityChanges: const Stream.empty(),
    );
    controller.addListener(() => notifications++);
    addTearDown(() => controller.dispose());

    expect(controller.status, ConnectivityStatus.checking);
    await tester.pump();
    expect(controller.status, ConnectivityStatus.online);
    expect(notifications, 1);
  });

  testWidgets('controller goes offline and polls', (tester) async {
    bool online = false;
    final controller = ConnectivityController(
      reachabilityChecker: () async => online,
      connectivityChanges: const Stream.empty(),
    );
    addTearDown(() => controller.dispose());

    await tester.pump();
    expect(controller.status, ConnectivityStatus.offline);

    online = true;
    await tester.pump(const Duration(seconds: 3));
    expect(controller.status, ConnectivityStatus.online);
  });
}
