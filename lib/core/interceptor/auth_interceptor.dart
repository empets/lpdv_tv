import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;
import 'package:http_interceptor/http_interceptor.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/config/env.dart';

import '../storage/auth_token_storage.dart';

/// Snapshot of a request so it can be replayed after a token refresh.
class _RequestSnapshot {
  const _RequestSnapshot({
    required this.method,
    required this.url,
    required this.headers,
    required this.body,
  });

  final String method;
  final Uri url;
  final Map<String, String> headers;
  final String? body;

  http.Request toRequest() {
    final request = http.Request(method, url)..headers.addAll(headers);
    if (body != null) {
      request.body = body!;
    }
    return request;
  }

  static _RequestSnapshot? from(BaseRequest request) {
    if (request is http.Request) {
      return _RequestSnapshot(
        method: request.method,
        url: request.url,
        headers: Map<String, String>.from(request.headers),
        body: request.body,
      );
    }
    return null;
  }
}

/// Injecte le jeton d'accès dans chaque requête et renouvelle la session
/// sur `401`.
///
/// Ce fichier ne fait AUCUN appel métier : il ne dépend d'aucun service ni
/// repository. Les services appellent simplement leur `http.Client` ; le
/// header `Authorization: Bearer <token>` est ajouté ici.
@lazySingleton
class AuthInterceptor extends InterceptorContract {
  static void log(String msg) => developer.log(msg, name: 'AuthInterceptor');

  static const _reset = '\x1B[0m';
  static const _cyan = '\x1B[36m';
  static const _green = '\x1B[32m';
  static const _yellow = '\x1B[33m';
  static const _magenta = '\x1B[35m';
  static const _orange = '\x1B[38;5;208m';

  final AuthTokenStorage _storage;

  /// Client brut (sans intercepteur) pour rejouer les requêtes et appeler
  /// `/auth/refresh` sans boucle infinie.
  final http.Client _plainClient = http.Client();

  _RequestSnapshot? _pendingRequest;

  AuthInterceptor({AuthTokenStorage? storage})
    : _storage = storage ?? AuthTokenStorage();

  static const _authPaths = ['/auth/login', '/auth/register', '/auth/logout'];

  bool _isAuthEndpoint(Uri url) =>
      _authPaths.any((path) => url.path.endsWith(path));

  @override
  FutureOr<BaseRequest> interceptRequest({required BaseRequest request}) async {
    _pendingRequest = _RequestSnapshot.from(request);

    // En-têtes communs à tous les appels de service. `http.Request.body`
    // pose `text/plain` par défaut : on force le JSON de l'API.
    request.headers['Content-Type'] = 'application/json';
    request.headers['Accept'] = 'application/json';

    final accessToken = await _storage.getAccessToken();
    if (accessToken != null && accessToken.isNotEmpty) {
      request.headers['authorization'] = 'Bearer $accessToken';
    }

    final body = request is http.Request ? request.body : '';
    final buffer = StringBuffer('curl -X ${request.method} ${request.url}');
    if (request is http.Request) {
      request.headers.forEach((key, value) {
        buffer.write(' -H "$key: $value"');
      });
      if (request.body.isNotEmpty) {
        buffer.write(" -d '${request.body}'");
      }
    }
    log(
      '$_cyan════════════════════════════════ 🛠 CURL [ ${request.url}]  ════════════════════════════════════════════════\n'
      '$_cyan CURL : ${buffer.toString()}$_reset',
    );

    log(
      '$_green════════════════════════════════ 🚀 REQUEST [ ${request.url}]  ════════════════════════════════════════════════\n'
      '$_green REQUEST : ${request.method}  ${request.url}\n$_reset',
    );

    return request;
  }

  @override
  FutureOr<BaseResponse> interceptResponse({
    required BaseResponse response,
  }) async {
    final pendingRequest = _pendingRequest;
    _pendingRequest = null;

    final body = response is http.Response ? response.body : '';
    // log(
    //   '$_magenta📥 RESPONSE statusCode=${response.statusCode} body=$body$_reset',
    // );
    log(
      '$_magenta════════════════════════════════ 📦  BODY [ ${response.request?.url}]   ════════════════════════════════════════════════\n'
      '$_magenta  BODY : $body$_reset',
    );

    if (response.statusCode != 401 || pendingRequest == null) {
      return response;
    }

    // Inutile de rafraîchir depuis une route d'authentification.
    if (_isAuthEndpoint(pendingRequest.url)) {
      return response;
    }

    final newAccessToken = await _refresh();

    if (newAccessToken == null) {
      await _storage.clear();
      return response;
    }

    final retryRequest = pendingRequest.toRequest();
    retryRequest.headers['authorization'] = 'Bearer $newAccessToken';
    log('$_orange🔄 RETRY   ${retryRequest.method} ${retryRequest.url}$_reset');
    final streamedRetry = await _plainClient.send(retryRequest);
    return http.Response.fromStream(streamedRetry);
  }

  /// Appelle `/auth/refresh` directement, sans passer par l'intercepteur.
  Future<String?> _refresh() async {
    final refreshToken = await _storage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      return null;
    }

    try {
      final response = await _plainClient.post(
        Uri.parse('${AppConfig.baseUrl}/auth/refresh'),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'refreshToken': refreshToken}),
      );

      if (response.statusCode != 201) {
        return null;
      }

      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final accessToken = body['accessToken'] as String?;
      final newRefreshToken = body['refreshToken'] as String?;

      await _storage.saveTokens(
        accessToken: accessToken,
        refreshToken: newRefreshToken ?? refreshToken,
      );

      return accessToken;
    } catch (error, stack) {
      developer.log(
        'refresh failed',
        name: 'AuthInterceptor',
        error: error,
        stackTrace: stack,
      );
      return null;
    }
  }

  @override
  FutureOr<bool> shouldInterceptRequest() => true;

  @override
  FutureOr<bool> shouldInterceptResponse() => true;
}
