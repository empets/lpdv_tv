import 'dart:convert';

import 'package:http/http.dart';

import 'api_error.dart';

/// Enveloppe d'un resultat d'appel reseau.
///
/// `fromResponse` extrait la charge utile selon l'enveloppe du backend
/// (liste directe, `{data: ...}`, `{item: ...}`, `{error/status}`).
/// Adapter UNIQUEMENT cette fonction si le backend change de format.
abstract class ApiResult<T> {
  static ApiResult<T> fromResponse<T>(
    Response response,
    T Function(dynamic) mapper,
  ) {
    try {
      final decoded = _decodeBody(response);

      if (decoded is List) {
        return Success(mapper(decoded));
      }
      if (decoded is! Map<String, dynamic>) {
        return ServerError(
          ApiError(code: '500', message: 'Reponse illisible.'),
        );
      }

      final status =
          response.statusCode >= 200 && response.statusCode < 300;
      if (!status) {
        return ServerError.fromResponse(response);
      }

      if (decoded.containsKey('data')) {
        return Success(mapper(decoded['data']));
      }
      if (decoded.containsKey('item')) {
        return Success(mapper(decoded['item']));
      }
      if (decoded.containsKey('error') || decoded.containsKey('status')) {
        return ServerError.fromResponse(response);
      }
      return Success(mapper(decoded));
    } catch (_) {
      return ServerError(
        ApiError(
          code: '500',
          message: 'Une erreur est survenue. Veuillez reessayer plus tard.',
        ),
      );
    }
  }

  static dynamic _decodeBody(Response response) {
    try {
      return json.decode(utf8.decode(response.bodyBytes));
    } catch (_) {
      return json.decode(response.body);
    }
  }
}

class Success<T> extends ApiResult<T> {
  Success(this.data);

  final T data;
}

class Failed<T> extends ApiResult<T> {
  Failed(this.errors);

  final ApiError errors;
}

class ServerError<T> extends Failed<T> {
  ServerError(super.errors);

  static ServerError<T> fromResponse<T>(Response response) {
    try {
      final body = json.decode(utf8.decode(response.bodyBytes));
      if (body is Map<String, dynamic>) {
        final rawError = body['error'];
        if (rawError is Map<String, dynamic>) {
          return ServerError(ApiError.fromJson(rawError));
        }
        if (rawError is String) {
          return ServerError(
            ApiError(
              code: '${body['code'] ?? response.statusCode}',
              message: rawError,
            ),
          );
        }
      }
    } catch (_) {
      // ignore: prefer_const_constructors
    }
    return ServerError(
      ApiError(
        code: '${response.statusCode}',
        message: 'Une erreur est survenue. Veuillez reessayer plus tard.',
      ),
    );
  }
}

class InternalError<T> extends Failed<T> {
  InternalError(super.errors);
}
