import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:lpdv_tv/core/interceptor/auth_interceptor.dart';
import 'package:lpdv_tv/core/storage/auth_token_storage.dart';

class _FakeTokenStorage extends AuthTokenStorage {
  _FakeTokenStorage({this.accessToken, this.refreshToken});

  String? accessToken;
  String? refreshToken;

  @override
  Future<String?> getAccessToken() async => accessToken;

  @override
  Future<String?> getRefreshToken() async => refreshToken;

  @override
  Future<void> saveTokens({String? accessToken, String? refreshToken}) async {
    this.accessToken = accessToken;
    this.refreshToken = refreshToken;
  }

  @override
  Future<void> clear() async {
    accessToken = null;
    refreshToken = null;
  }
}

void main() {
  group('AuthInterceptor session guard', () {
    test(
      '401 from a previous session does not clear tokens of the new session',
      () async {
        final storage = _FakeTokenStorage(
          accessToken: 'old-access',
          refreshToken: 'old-refresh',
        );
        final interceptor = AuthInterceptor(storage: storage);

        await interceptor.interceptRequest(
          request: http.Request(
            'GET',
            Uri.parse('https://api.example.test/contents'),
          ),
        );

        // Déconnexion puis reconnexion pendant que la requête est en vol.
        storage
          ..accessToken = 'new-access'
          ..refreshToken = 'new-refresh';

        final response = await interceptor.interceptResponse(
          response: http.Response('', 401),
        );

        expect(response.statusCode, 401);
        expect(storage.accessToken, 'new-access');
        expect(storage.refreshToken, 'new-refresh');
      },
    );

    test(
      '401 of the current session without refresh token clears its tokens',
      () async {
        final storage = _FakeTokenStorage(
          accessToken: 'access',
          refreshToken: null,
        );
        final interceptor = AuthInterceptor(storage: storage);

        await interceptor.interceptRequest(
          request: http.Request(
            'GET',
            Uri.parse('https://api.example.test/contents'),
          ),
        );

        await interceptor.interceptResponse(response: http.Response('', 401));

        expect(storage.accessToken, isNull);
      },
    );
  });
}
