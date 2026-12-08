import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_error.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/auth/data/models/authen_model.dart';
import 'package:lpdv_tv/feature/auth/data/remote_service/remote_service_repository.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';

/// Appels HTTP bruts du domaine auth.
///
/// Les headers (`Content-Type`, `Accept`, `Authorization`) sont posés par
/// l'intercepteur auth : aucun header n'est déclaré ici.
@LazySingleton(as: AuthRemoteServiceRepository)
class RemoteServiceRepositoryImpl implements AuthRemoteServiceRepository {
  RemoteServiceRepositoryImpl(this.httpClient);

  final http.Client httpClient;

  @override
  Future<ApiResult<AuthRegisterResponsModel>> authenRegister(
    RequestAuthRegister parama,
  ) async {
    final response = await httpClient.post(
      Uri.parse('${AppConfig.baseUrl}/auth/register'),
      // Corps PLAT : le contrat `RegisterDto` n'accepte pas d'enveloppe
      // `{ data, user, deviceId, serviceLibelle }`.
      body: jsonEncode(parama.toJson()..removeWhere((_, value) => value == '')),
    );

    final dynamic decoded;
    try {
      decoded = jsonDecode(utf8.decode(response.bodyBytes));
    } catch (_) {
      return _error('Réponse invalide du serveur.', response.statusCode);
    }

    // Inscription réussie : { user, accessToken, refreshToken }.
    if (response.statusCode >= 200 &&
        response.statusCode < 300 &&
        decoded is Map<String, dynamic>) {
      return Success(AuthRegisterResponsModel.fromJson(decoded));
    }

    // Erreur : { statusCode, message (string ou tableau), error }.
    var message = 'Erreur ${response.statusCode}.';
    if (decoded is Map<String, dynamic>) {
      final raw = decoded['message'];
      if (raw is List) {
        message = raw.join('\n');
      } else if (raw is String && raw.isNotEmpty) {
        message = raw;
      } else if (decoded['error'] is String) {
        message = decoded['error'] as String;
      }
    }

    return _error(message, response.statusCode);
  }

  ServerError<AuthRegisterResponsModel> _error(String message, int code) {
    return ServerError(ApiError(code: '$code', message: message));
  }
}
