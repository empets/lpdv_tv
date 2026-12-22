import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/repository/intervenants_repository.dart';

class GetIntervenantParams {
  const GetIntervenantParams({required this.idOrSlug, this.lang = 'fr'});

  final String idOrSlug;
  final String? lang;
}

@lazySingleton
class GetIntervenantUsecase
    implements UseCase<Intervenant, GetIntervenantParams> {
  GetIntervenantUsecase(this.repository);

  final IntervenantsRepository repository;

  @override
  Future<Either<Failure, Intervenant>> call(GetIntervenantParams params) {
    return repository.getIntervenant(params.idOrSlug, lang: params.lang);
  }
}
