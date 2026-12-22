import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/intervenants/data/remote_service/intervenants_remote_service.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/repository/intervenants_repository.dart';

@LazySingleton(as: IntervenantsRepository)
class IntervenantsRepositoryImpl implements IntervenantsRepository {
  IntervenantsRepositoryImpl(this._remoteService);

  final IntervenantsRemoteService _remoteService;

  @override
  Future<Either<Failure, List<Intervenant>>> getIntervenants({
    String? role,
    String? lang,
  }) => handlerRequestMapToDomain(
    request: () =>
        _remoteService.getIntervenants(role: role, lang: lang),
    mapping: (models) => models.map(IntervenantModel.toDomain).toList(),
  );

  @override
  Future<Either<Failure, Intervenant>> getIntervenant(
    String idOrSlug, {
    String? lang,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getIntervenant(idOrSlug, lang: lang),
    mapping: IntervenantModel.toDomain,
  );
}
