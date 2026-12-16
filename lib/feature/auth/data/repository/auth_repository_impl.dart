import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/storage/auth_token_storage.dart';
import 'package:lpdv_tv/feature/auth/data/models/authen_model.dart';
import 'package:lpdv_tv/feature/auth/data/remote_service/remote_service_repository.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/respons/auth_respons.dart';
import 'package:lpdv_tv/feature/auth/domaine/repository/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteService, this._tokenStorage);

  final AuthRemoteServiceRepository _remoteService;
  final AuthTokenStorage _tokenStorage;

  Future<void> _saveTokens(AuthRegisterRespons domain) =>
      _tokenStorage.saveTokens(
        accessToken: domain.accessToken,
        refreshToken: domain.refreshToken,
      );

  Future<void> _saveLoginTokens(AuthLoginRespons domain) =>
      _tokenStorage.saveTokens(
        accessToken: domain.accessToken,
        refreshToken: domain.refreshToken,
      );

  @override
  Future<Either<Failure, AuthRegisterRespons>> authenRegister(
    RequestAuthRegister request,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.authenRegister(request),
    mapping: AuthRegisterResponsModel.toDomain,
    onSaveSuccess: _saveTokens,
  );

  @override
  Future<Either<Failure, AuthLoginRespons>> authenLogin(
    RequestAuthLogin request,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.authenLogin(request),
    mapping: AuthLoginResponsModel.toDomain,
    onSaveSuccess: _saveLoginTokens,
  );

  @override
  Future<Either<Failure, Unit>> logout() => handlerRequestMapToDomain(
    request: () => _remoteService.logout(),
    mapping: (_) => unit,
    onSaveSuccess: (_) => _tokenStorage.clear(),
  );
}
