import 'package:dartz/dartz.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/respons/auth_respons.dart';
import 'package:lpdv_tv/feature/auth/domaine/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthenRegisterUsecase
    implements UseCase<AuthRegisterRespons, RequestAuthRegister> {
  AuthenRegisterUsecase(this.repository);

  final AuthRepository repository;
  @override
  Future<Either<Failure, AuthRegisterRespons>> call(
    RequestAuthRegister params,
  ) async {
    return repository.authenRegister(params);
  }
}
