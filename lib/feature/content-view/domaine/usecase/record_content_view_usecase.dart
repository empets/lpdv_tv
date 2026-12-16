import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/content-view/domaine/repository/content_view_repository.dart';

/// Enregistre la vue d'un contenu via l'API `POST /analytics/view`.
@lazySingleton
class RecordContentViewUsecase implements UseCase<bool, String> {
  RecordContentViewUsecase(this.repository);

  final ContentViewRepository repository;

  @override
  Future<Either<Failure, bool>> call(String contentId) {
    return repository.recordView(contentId);
  }
}
