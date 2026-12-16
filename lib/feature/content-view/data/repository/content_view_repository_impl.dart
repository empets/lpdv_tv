import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/content-view/data/remote_service/content_view_remote_service.dart';
import 'package:lpdv_tv/feature/content-view/domaine/repository/content_view_repository.dart';

/// Implémentation du repository d'enregistrement de vue de contenu.
@LazySingleton(as: ContentViewRepository)
class ContentViewRepositoryImpl implements ContentViewRepository {
  ContentViewRepositoryImpl(this.remoteService);

  final ContentViewRemoteService remoteService;

  @override
  Future<Either<Failure, bool>> recordView(String contentId) async {
    // Un identifiant de session stable le temps de la vie de l'application.
    final sessionId = '00000000-0000-0000-0000-000000000000';
    final result = await remoteService.recordView(contentId, sessionId);

    if (result is Success<bool>) {
      return Right(result.data);
    }
    final failed = result as Failed<dynamic>;
    return Left(
      ServerFailure(
        message: failed.errors.message ?? '',
        code: failed.errors.code ?? '',
      ),
    );
  }
}
