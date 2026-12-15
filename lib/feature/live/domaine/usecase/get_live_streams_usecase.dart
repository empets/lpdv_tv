import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/repository/live_repository.dart';

class GetLiveStreamsParams {
  const GetLiveStreamsParams({this.status, this.lang});

  final LiveStreamFilter? status;
  final String? lang;
}

@lazySingleton
class GetLiveStreamsUsecase
    implements UseCase<List<LiveStream>, GetLiveStreamsParams> {
  GetLiveStreamsUsecase(this.repository);

  final LiveRepository repository;

  @override
  Future<Either<Failure, List<LiveStream>>> call(GetLiveStreamsParams params) {
    return repository.getLiveStreams(status: params.status, lang: params.lang);
  }
}
