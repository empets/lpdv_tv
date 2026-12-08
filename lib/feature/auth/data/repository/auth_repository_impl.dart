import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/storage/auth_token_storage.dart';
import 'package:lpdv_tv/feature/auth/data/models/authen_model.dart';
import 'package:lpdv_tv/feature/auth/data/remote_service/remote_service_repository.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/respons/auth_respons.dart';
import 'package:lpdv_tv/feature/auth/domaine/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteService, this._tokenStorage);

  final AuthRemoteServiceRepository _remoteService;
  final AuthTokenStorage _tokenStorage;

  @override
  Future<Either<Failure, AuthRegisterRespons>> authenRegister(
    RequestAuthRegister request,
  ) async {
    final result = await _remoteService.authenRegister(request);

    if (result is Success<AuthRegisterResponsModel>) {
      final domain = result.data.toDomain();
      await _tokenStorage.saveTokens(
        accessToken: domain.accessToken,
        refreshToken: domain.refreshToken,
      );
      return Right(domain);
    }

    if (result is Failed<AuthRegisterResponsModel>) {
      return Left(
        Failure(
          result.errors.message ??
              "Une erreur est survenue lors de l'inscription.",
        ),
      );
    }

    return const Left(
      Failure("Une erreur est survenue lors de l'inscription."),
    );
  }
}
