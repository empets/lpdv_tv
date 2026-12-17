import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/session/session_controller.dart';
import 'package:lpdv_tv/core/session/session_switcher.dart';
import 'package:lpdv_tv/core/storage/auth_token_storage.dart';

class _FakeTokenStorage extends AuthTokenStorage {
  _FakeTokenStorage({this.accessToken});

  String? accessToken;

  @override
  Future<String?> getAccessToken() async => accessToken;
}

class _AuthenticatedProbe extends StatefulWidget {
  const _AuthenticatedProbe({required this.onInit, required this.onDispose});

  final VoidCallback onInit;
  final VoidCallback onDispose;

  @override
  State<_AuthenticatedProbe> createState() => _AuthenticatedProbeState();
}

class _AuthenticatedProbeState extends State<_AuthenticatedProbe> {
  @override
  void initState() {
    super.initState();
    widget.onInit();
  }

  @override
  void dispose() {
    widget.onDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const Text('overview');
}

Widget _app(
  SessionController controller, {
  VoidCallback? onInit,
  VoidCallback? onDispose,
}) {
  return MaterialApp(
    home: SessionSwitcher(
      controller: controller,
      loadingBuilder: (_) => const Text('loading'),
      unauthenticatedBuilder: (_) => const Text('login'),
      authenticatedBuilder: (_) => _AuthenticatedProbe(
        onInit: onInit ?? () {},
        onDispose: onDispose ?? () {},
      ),
    ),
  );
}

void main() {
  group('SessionSwitcher', () {
    testWidgets('shows loading then login when no token is stored', (
      tester,
    ) async {
      final controller = SessionController(
        storage: _FakeTokenStorage(accessToken: null),
      );
      await tester.pumpWidget(_app(controller));
      expect(find.text('loading'), findsOneWidget);

      await controller.initialize();
      await tester.pump();

      expect(find.text('login'), findsOneWidget);
      expect(find.text('overview'), findsNothing);
    });

    testWidgets('shows overview directly when a token is stored', (
      tester,
    ) async {
      final controller = SessionController(
        storage: _FakeTokenStorage(accessToken: 'token'),
      );
      await tester.pumpWidget(_app(controller));

      await controller.initialize();
      await tester.pump();

      expect(find.text('overview'), findsOneWidget);
      expect(find.text('login'), findsNothing);
    });

    testWidgets(
      'login/logout switches root and reconnect mounts a fresh overview',
      (tester) async {
        final controller = SessionController(
          storage: _FakeTokenStorage(accessToken: null),
        );
        var initCount = 0;
        var disposeCount = 0;
        await tester.pumpWidget(
          _app(
            controller,
            onInit: () => initCount++,
            onDispose: () => disposeCount++,
          ),
        );
        await controller.initialize();
        await tester.pump();
        expect(find.text('login'), findsOneWidget);

        controller.onLoginSuccess();
        await tester.pump();
        expect(find.text('overview'), findsOneWidget);
        expect(initCount, 1);

        controller.onLogoutSuccess();
        await tester.pump();
        expect(find.text('login'), findsOneWidget);
        expect(disposeCount, 1);

        controller.onLoginSuccess();
        await tester.pump();
        expect(find.text('overview'), findsOneWidget);
        expect(initCount, 2);
        expect(disposeCount, 1);
      },
    );
  });
}
