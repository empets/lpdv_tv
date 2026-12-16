import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/auth/data/models/authen_model.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';

abstract class AuthRemoteServiceRepository {
  Future<ApiResult<AuthRegisterResponsModel>> authenRegister(
    RequestAuthRegister parama,
  );

  Future<ApiResult<AuthLoginResponsModel>> authenLogin(
    RequestAuthLogin request,
  );

  Future<ApiResult<Unit>> logout();
}
