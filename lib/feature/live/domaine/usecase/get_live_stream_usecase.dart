import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/repository/live_repository.dart';

class GetLiveStreamParams {
  const GetLiveStreamParams({required this.idOrSlug, this.lang});

  final String idOrSlug;
  final String? lang;
}

@lazySingleton
class GetLiveStreamUsecase implements UseCase<LiveStream, GetLiveStreamParams> {
  GetLiveStreamUsecase(this.repository);

  final LiveRepository repository;

  @override
  Future<Either<Failure, LiveStream>> call(GetLiveStreamParams params) {
    return repository.getLiveStream(params.idOrSlug, lang: params.lang);
  }
}
