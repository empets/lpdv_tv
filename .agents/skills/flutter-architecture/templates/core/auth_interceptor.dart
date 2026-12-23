import 'dart:async';

import 'package:http/http.dart' as http;
import 'package:http_interceptor/http_interceptor.dart';
import 'package:injectable/injectable.dart';

import 'package:{{package}}/core/storage/auth_token_storage.dart';

/// Ajoute les headers communs et `Authorization: Bearer <token>`.
///
/// Ne journalise JAMAIS les headers, tokens ni corps de requete.
/// Aucun appel metier ici : uniquement transport.
@lazySingleton
class AuthInterceptor extends InterceptorContract {
  AuthInterceptor({AuthTokenStorage? storage})
    : _storage = storage ?? AuthTokenStorage();

  final AuthTokenStorage _storage;

  static const _authPaths = ['/auth/login', '/auth/register', '/auth/logout'];

  bool _isAuthEndpoint(Uri url) => _authPaths.any(url.path.endsWith);

  @override
  FutureOr<BaseRequest> interceptRequest({required BaseRequest request}) async {
    request.headers['Content-Type'] = 'application/json';
    request.headers['Accept'] = 'application/json';

    final accessToken = await _storage.getAccessToken();
    if (accessToken != null && accessToken.isNotEmpty) {
      request.headers['authorization'] = 'Bearer $accessToken';
    }
    return request;
  }

  @override
  FutureOr<BaseResponse> interceptResponse({
    required BaseResponse response,
  }) async {
    final request = response.request;
    if (response.statusCode != 401 || request == null) return response;
    if (_isAuthEndpoint(request.url)) return response;

    // TODO: implementer refresh + replay de la requete une seule fois,
    // ou deleguer au service d'auth dedie. Ne pas boucler sur /auth/refresh.
    await _storage.clear();
    return response;
  }
}
