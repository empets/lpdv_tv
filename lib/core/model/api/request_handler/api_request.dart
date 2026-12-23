import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/exception.dart';

/// Timeout par défaut pour les requêtes HTTP (30 secondes)
const Duration defaultRequestTimeout = Duration(seconds: 30);

/// Effectue une requête POST et retourne le résultat parsé
Future<ApiResult<T>> postRequest<T>({
  required http.Client client,
  required String baseUrl,
  required String endpoint,
  required Object body,
  required T Function(dynamic item) fromJson,
  Map<String, String>? headers,
  Duration timeout = defaultRequestTimeout,
  bool ignoreResponseBody = false,
}) async {
  try {
    final response = await client
        .post(
          Uri.parse('$baseUrl/$endpoint'),
          body: json.encode(body),
          headers: headers ?? {'Content-Type': 'application/json'},
        )
        .timeout(timeout);

    return _handleResponse(
      response,
      fromJson,
      ignoreResponseBody: ignoreResponseBody,
    );
  } on TimeoutException {
    throw NetWorkException();
  }
}

/// Effectue une requête PUT et retourne le résultat parsé
Future<ApiResult<T>> putRequest<T>({
  required http.Client client,
  required String baseUrl,
  required String endpoint,
  required Object body,
  required T Function(dynamic item) fromJson,
  Map<String, String>? headers,
  Duration timeout = defaultRequestTimeout,
  bool ignoreResponseBody = false,
}) async {
  try {
    final response = await client
        .put(
          Uri.parse('$baseUrl/$endpoint'),
          body: json.encode(body),
          headers: headers ?? {'Content-Type': 'application/json'},
        )
        .timeout(timeout);

    return _handleResponse(
      response,
      fromJson,
      ignoreResponseBody: ignoreResponseBody,
    );
  } on TimeoutException {
    throw NetWorkException();
  }
}

/// Effectue une requête PATCH et retourne le résultat parsé
Future<ApiResult<T>> patchRequest<T>({
  required http.Client client,
  required String baseUrl,
  required String endpoint,
  required Object body,
  required T Function(dynamic item) fromJson,
  Map<String, String>? headers,
  Duration timeout = defaultRequestTimeout,
}) async {
  try {
    final response = await client
        .patch(
          Uri.parse('$baseUrl/$endpoint'),
          body: json.encode(body),
          headers: headers ?? {'Content-Type': 'application/json'},
        )
        .timeout(timeout);

    return _handleResponse(response, fromJson);
  } on TimeoutException {
    throw NetWorkException();
  }
}

/// Effectue une requête DELETE et retourne le résultat parsé
Future<ApiResult<T>> deleteRequest<T>({
  required http.Client client,
  required String baseUrl,
  required String endpoint,
  required T Function(dynamic item) fromJson,
  Object? body,
  Map<String, String>? headers,
  Duration timeout = defaultRequestTimeout,
}) async {
  try {
    final uri = Uri.parse('$baseUrl/$endpoint');
    final requestHeaders = headers ?? {'Content-Type': 'application/json'};
    final response =
        await (body == null
                ? client.delete(uri, headers: requestHeaders)
                : client.delete(
                    uri,
                    body: json.encode(body),
                    headers: requestHeaders,
                  ))
            .timeout(timeout);

    return _handleResponse(response, fromJson);
  } on TimeoutException {
    throw NetWorkException();
  }
}

/// Effectue une requête GET et retourne le résultat parsé
Future<ApiResult<T>> getRequest<T>({
  required http.Client client,
  required String baseUrl,
  required String endpoint,
  required T Function(dynamic item) fromJson,
  Map<String, String>? headers,
  Duration timeout = defaultRequestTimeout,
  required bool isPosRequest,
}) async {
  try {
    final response =
        await (isPosRequest
                ? client.post(
                    Uri.parse('$baseUrl/$endpoint'),
                    body: json.encode({}),
                    headers: headers ?? {'Content-Type': 'application/json'},
                  )
                : client.get(
                    Uri.parse('$baseUrl/$endpoint'),
                    headers: headers ?? {'Content-Type': 'application/json'},
                  ))
            .timeout(timeout);

    return _handleResponse(response, fromJson);
  } on TimeoutException {
    throw NetWorkException();
  }
}

/// Traite la réponse HTTP et retourne le résultat approprié
ApiResult<T> _handleResponse<T>(
  http.Response response,
  T Function(dynamic item) fromJson, {
  bool ignoreResponseBody = false,
}) {
  if (response.statusCode >= 200 && response.statusCode < 300) {
    if (ignoreResponseBody || response.body.isEmpty) {
      return Success(fromJson(null));
    }
    return ApiResult.fromResponse(response, fromJson);
  } else if (response.statusCode == 400 ||
      response.statusCode == 402 ||
      response.statusCode == 403) {
    // Le message du backend (souvent technique) n'est pas affiché : un 401/403
    // qui arrive ici a déjà échappé au renouvellement de token.
    final body = json.decode(response.body) as Map<String, dynamic>;

    throw InternalException(
      message:  body['message']?.toString() ?? "Une erreur est survenue",
      statusCode: response.statusCode,
    );
  } else if (response.statusCode == 404) {
    throw NotFoundException();
  } else if (response.statusCode >= 500) {
    var message = 'Une erreur serveur est survenue';
    try {
      final body = json.decode(response.body) as Map<String, dynamic>;

      message = (body['error'] as String?) ?? message;
    } catch (_) {
      message = 'Une erreur est survenue. Veuillez réessayer plus tard.';
    }
    throw InternalException(message: message);
  } else {
    final body = json.decode(response.body) as Map<String, dynamic>;
    throw InternalException(message: body['message']?.toString() ?? response.body.toString());
  }
}
