import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/connexion/connectivity_controller.dart';

Future<void> _settle(
  WidgetTester tester,
  ConnectivityController controller, [
  Duration max = const Duration(seconds: 6),
]) async {
  final stopwatch = Stopwatch()..start();
  while (controller.status == ConnectivityStatus.checking &&
      stopwatch.elapsed < max) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  testWidgets('starts online after initial check', (tester) async {
    var online = true;
    var calls = 0;
    final events = StreamController<List<ConnectivityResult>>();
    final controller = ConnectivityController(
      reachabilityChecker: () async {
        calls++;
        return online;
      },
      connectivityChanges: events.stream,
    );
    addTearDown(() async {
      controller.dispose();
      await events.close();
    });

    expect(controller.status, ConnectivityStatus.checking);
    await _settle(tester, controller);
    expect(controller.status, ConnectivityStatus.online);
    expect(calls, 1);

    // Pas de nouveau contrôle périodique une fois en ligne.
    await tester.pump(const Duration(seconds: 12));
    expect(calls, 1);
  });

  testWidgets('starts offline and polls every 3 seconds', (tester) async {
    var online = false;
    var calls = 0;
    final events = StreamController<List<ConnectivityResult>>();
    final controller = ConnectivityController(
      reachabilityChecker: () async {
        calls++;
        return online;
      },
      connectivityChanges: events.stream,
    );
    addTearDown(() async {
      controller.dispose();
      await events.close();
    });

    await tester.pump();
    await _settle(tester, controller);
    expect(controller.status, ConnectivityStatus.offline);
    expect(calls, 1);

    await tester.pump(const Duration(seconds: 3));
    expect(calls, 2);
    await tester.pump(const Duration(seconds: 3));
    expect(calls, 3);

    // Reconnecter pour arrêter le polling (pas de timer en attente à la fin).
    online = true;
    await tester.pump(const Duration(seconds: 4));
    expect(controller.status, ConnectivityStatus.online);
    expect(calls, greaterThanOrEqualTo(3));
  });

  testWidgets('network change shows offline and restore hides it', (
    tester,
  ) async {
    var online = true;
    final events = StreamController<List<ConnectivityResult>>();
    final controller = ConnectivityController(
      reachabilityChecker: () async => online,
      connectivityChanges: events.stream,
    );
    addTearDown(() async {
      controller.dispose();
      await events.close();
    });
    await tester.pump();
    expect(controller.status, ConnectivityStatus.online);

    online = false;
    events.add([ConnectivityResult.none]);
    await tester.pump();
    expect(controller.status, ConnectivityStatus.offline);

    online = true;
    events.add([ConnectivityResult.wifi]);
    await tester.pump();
    expect(controller.status, ConnectivityStatus.online);
  });

  testWidgets('periodic check restores online without network event', (
    tester,
  ) async {
    var online = false;
    final events = StreamController<List<ConnectivityResult>>();
    final controller = ConnectivityController(
      reachabilityChecker: () async => online,
      connectivityChanges: events.stream,
    );
    addTearDown(() async {
      controller.dispose();
      await events.close();
    });
    await tester.pump();
    expect(controller.status, ConnectivityStatus.offline);

    online = true;
    await tester.pump(const Duration(seconds: 3));
    expect(controller.status, ConnectivityStatus.online);
  });

  testWidgets('serializes checks and ignores stale results', (tester) async {
    final first = Completer<bool>();
    final second = Completer<bool>();
    var calls = 0;
    final events = StreamController<List<ConnectivityResult>>();
    final controller = ConnectivityController(
      reachabilityChecker: () {
        calls++;
        return calls == 1 ? first.future : second.future;
      },
      connectivityChanges: events.stream,
    );
    addTearDown(() async {
      controller.dispose();
      await events.close();
    });

    await tester.pump();
    expect(calls, 1);
    expect(controller.status, ConnectivityStatus.checking);

    // Un événement réseau arrive pendant la première vérification.
    events.add([ConnectivityResult.wifi]);
    await tester.pump();
    expect(calls, 1, reason: 'no overlapping check while first is pending');

    // Le premier résultat (offline) est obsolète : ignoré.
    first.complete(false);
    await tester.pump();
    expect(calls, 2);
    expect(controller.status, ConnectivityStatus.checking);

    second.complete(true);
    await tester.pump();
    expect(controller.status, ConnectivityStatus.online);
  });

  testWidgets('checker errors are treated as offline', (tester) async {
    final events = StreamController<List<ConnectivityResult>>();
    var failing = true;
    final controller = ConnectivityController(
      reachabilityChecker: () async {
        if (failing) {
          failing = false;
          throw Exception('dns failure');
        }
        return true;
      },
      connectivityChanges: events.stream,
    );
    addTearDown(() async {
      controller.dispose();
      await events.close();
    });

    await tester.pump();
    await _settle(tester, controller);
    expect(controller.status, ConnectivityStatus.offline);
    // Le contrôle périodique finit par réussir et retire l'écran.
    await tester.pump(const Duration(seconds: 4));
    expect(controller.status, ConnectivityStatus.online);
  });

  testWidgets('dispose stops timer, stream, lifecycle and in-flight results', (
    tester,
  ) async {
    var calls = 0;
    final pending = Completer<bool>();
    final events = StreamController<List<ConnectivityResult>>();
    final controller = ConnectivityController(
      reachabilityChecker: () {
        calls++;
        return calls == 1 ? Future.value(false) : pending.future;
      },
      connectivityChanges: events.stream,
    );
    var notifications = 0;
    controller.addListener(() => notifications++);

    await tester.pump();
    expect(controller.status, ConnectivityStatus.offline);
    final notificationsBefore = notifications;
    final callsBeforeDispose = calls;

    controller.dispose();

    await tester.pump(const Duration(seconds: 12));
    events.add([ConnectivityResult.none]);
    await tester.pump();
    pending.complete(true);
    await tester.pump();
    await events.close();

    expect(calls, callsBeforeDispose, reason: 'no checks after dispose');
    expect(notifications, notificationsBefore);
  });
}
