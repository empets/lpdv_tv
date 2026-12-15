import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/signed_download.dart';
import 'package:lpdv_tv/feature/library/domaine/repository/library_repository.dart';

class GetBookDownloadParams {
  const GetBookDownloadParams({required this.id, this.kind});

  final String id;
  final String? kind;
}

@lazySingleton
class GetBookDownloadUsecase
    implements UseCase<SignedDownload, GetBookDownloadParams> {
  GetBookDownloadUsecase(this.repository);

  final LibraryRepository repository;

  @override
  Future<Either<Failure, SignedDownload>> call(GetBookDownloadParams params) {
    return repository.getBookDownload(params.id, kind: params.kind);
  }
}
