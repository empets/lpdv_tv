import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/session/session_controller.dart';
import 'package:lpdv_tv/core/storage/auth_token_storage.dart';

class _FakeTokenStorage extends AuthTokenStorage {
  _FakeTokenStorage({this.accessToken});

  String? accessToken;

  @override
  Future<String?> getAccessToken() async => accessToken;
}

void main() {
  group('SessionController', () {
    test('is unresolved before initialize', () {
      final controller = SessionController(
        storage: _FakeTokenStorage(accessToken: 'token'),
      );

      expect(controller.isResolved, isFalse);
      expect(controller.isAuthenticated, isFalse);
    });

    test('resolves to unauthenticated when no token is stored', () async {
      final controller = SessionController(
        storage: _FakeTokenStorage(accessToken: null),
      );
      var notifications = 0;
      controller.addListener(() => notifications++);

      await controller.initialize();

      expect(controller.isResolved, isTrue);
      expect(controller.status, SessionStatus.unauthenticated);
      expect(controller.isAuthenticated, isFalse);
      expect(notifications, 1);
    });

    test('resolves to authenticated when a token is stored', () async {
      final controller = SessionController(
        storage: _FakeTokenStorage(accessToken: 'access-token'),
      );

      await controller.initialize();

      expect(controller.isResolved, isTrue);
      expect(controller.status, SessionStatus.authenticated);
      expect(controller.isAuthenticated, isTrue);
    });

    test('login and logout transitions notify listeners', () async {
      final controller = SessionController(
        storage: _FakeTokenStorage(accessToken: null),
      );
      await controller.initialize();
      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.onLoginSuccess();
      expect(controller.status, SessionStatus.authenticated);
      expect(notifications, 1);

      // Même statut : pas de notification redondante.
      controller.onLoginSuccess();
      expect(notifications, 1);

      controller.onLogoutSuccess();
      expect(controller.status, SessionStatus.unauthenticated);
      expect(notifications, 2);
    });
  });
}
