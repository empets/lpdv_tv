import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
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
    RequestAuthRegister params,
  ) async {
    return postRequest(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'auth/register',
      body: params.toJson(),
      fromJson: (items) => AuthRegisterResponsModel.fromJson(items as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResult<AuthLoginResponsModel>> authenLogin(
    RequestAuthLogin params,
  ) async {
    return postRequest(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'auth/login',
      body: params.toJson(),
      fromJson: (items) => AuthLoginResponsModel.fromJson(items as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResult<Unit>> logout() async {
    return postRequest<Unit>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'auth/logout',
      body: const <String, dynamic>{},
      fromJson: (_) => unit,
      ignoreResponseBody: true,
    );
  }
}
