import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../api_result.dart';
import '../../error/exception.dart';

const Duration defaultRequestTimeout = Duration(seconds: 30);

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
    final response = await (body == null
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

Future<ApiResult<T>> getRequest<T>({
  required http.Client client,
  required String baseUrl,
  required String endpoint,
  required T Function(dynamic item) fromJson,
  Map<String, String>? headers,
  Duration timeout = defaultRequestTimeout,
  bool isPosRequest = false,
}) async {
  try {
    final uri = Uri.parse('$baseUrl/$endpoint');
    final requestHeaders = headers ?? {'Content-Type': 'application/json'};
    final response = await (isPosRequest
            ? client.post(uri, body: json.encode({}), headers: requestHeaders)
            : client.get(uri, headers: requestHeaders))
        .timeout(timeout);
    return _handleResponse(response, fromJson);
  } on TimeoutException {
    throw NetWorkException();
  }
}

ApiResult<T> _handleResponse<T>(
  http.Response response,
  T Function(dynamic item) fromJson, {
  bool ignoreResponseBody = false,
}) {
  final status = response.statusCode;
  if (status >= 200 && status < 300) {
    if (ignoreResponseBody || response.body.isEmpty) {
      return Success(fromJson(null));
    }
    return ApiResult.fromResponse(response, fromJson);
  }
  if (status == 400 || status == 402 || status == 403) {
    throw InternalException(
      message: _extractMessage(response) ?? 'Une erreur est survenue',
      statusCode: status,
    );
  }
  if (status == 404) {
    throw NotFoundException();
  }
  if (status >= 500) {
    throw InternalException(
      message: _extractMessage(response) ?? 'Une erreur serveur est survenue',
      statusCode: status,
    );
  }
  throw InternalException(
    message: _extractMessage(response) ?? response.body,
    statusCode: status,
  );
}

String? _extractMessage(http.Response response) {
  try {
    final body = json.decode(utf8.decode(response.bodyBytes));
    if (body is Map<String, dynamic>) {
      final message = body['message'] ?? body['error'];
      return message?.toString();
    }
  } catch (_) {
    // corps non JSON
  }
  return null;
}
