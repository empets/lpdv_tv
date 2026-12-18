import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/feature_update/data/local_service/feature_update_seen_storage.dart';
import 'package:lpdv_tv/feature/feature_update/data/models/feature_update_model.dart';
import 'package:lpdv_tv/feature/feature_update/data/remote_service/feature_update_remote_service.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/repository/feature_update_repository.dart';

@LazySingleton(as: FeatureUpdateRepository)
class FeatureUpdateRepositoryImpl implements FeatureUpdateRepository {
  FeatureUpdateRepositoryImpl(this.remoteService, this.seenStorage);

  final FeatureUpdateRemoteService remoteService;
  final FeatureUpdateSeenStorage seenStorage;

  @override
  Future<Either<Failure, FeatureUpdate?>> checkFeatureUpdate() async {
    final result =
        await handlerRequestMapToDomain<FeatureUpdateModel?, FeatureUpdate?>(
          request: remoteService.getCurrent,
          mapping: (model) =>
              model == null ? null : FeatureUpdateModel.toDomain(model),
        );

    final update = result.fold((_) => null, (update) => update);
    if (update == null) return result;

    try {
      final isSeen = await seenStorage.isSeen(update.id);
      if (isSeen) return const Right(null);
    } catch (_) {
      return const Right(null);
    }

    return result;
  }

  @override
  Future<Either<Failure, bool>> markFeatureUpdateSeen(String id) async {
    try {
      await seenStorage.markSeen(id);
      return const Right(true);
    } catch (error) {
      return Left(CacheFailure(error.toString()));
    }
  }
}
