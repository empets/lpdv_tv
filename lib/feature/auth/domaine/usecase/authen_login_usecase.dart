import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/respons/auth_respons.dart';
import 'package:lpdv_tv/feature/auth/domaine/repository/auth_repository.dart';

@lazySingleton
class AuthenLoginUsecase
    implements UseCase<AuthLoginRespons, RequestAuthLogin> {
  AuthenLoginUsecase(this.repository);

  final AuthRepository repository;
  @override
  Future<Either<Failure, AuthLoginRespons>> call(
    RequestAuthLogin params,
  ) async {
    return repository.authenLogin(params);
  }
}
