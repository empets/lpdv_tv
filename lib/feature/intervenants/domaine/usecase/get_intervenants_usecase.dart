import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/repository/intervenants_repository.dart';

class GetIntervenantsParams {
  const GetIntervenantsParams({this.role, this.lang = 'fr'});

  final String? role;
  final String? lang;
}

@lazySingleton
class GetIntervenantsUsecase
    implements UseCase<List<Intervenant>, GetIntervenantsParams> {
  GetIntervenantsUsecase(this.repository);

  final IntervenantsRepository repository;

  @override
  Future<Either<Failure, List<Intervenant>>> call(
    GetIntervenantsParams params,
  ) {
    return repository.getIntervenants(role: params.role, lang: params.lang);
  }
}
