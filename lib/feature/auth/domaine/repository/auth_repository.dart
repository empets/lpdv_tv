import 'package:dartz/dartz.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/respons/auth_respons.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthRegisterRespons>> authenRegister(
    RequestAuthRegister request,
  );

  Future<Either<Failure, AuthLoginRespons>> authenLogin(
    RequestAuthLogin request,
  );

  Future<Either<Failure, Unit>> logout();
}
