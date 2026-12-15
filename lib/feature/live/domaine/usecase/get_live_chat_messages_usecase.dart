import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_chat_message.dart';
import 'package:lpdv_tv/feature/live/domaine/repository/live_repository.dart';

class GetLiveChatMessagesParams {
  const GetLiveChatMessagesParams({required this.liveId, this.limit});

  final String liveId;
  final int? limit;
}

@lazySingleton
class GetLiveChatMessagesUsecase
    implements UseCase<List<LiveChatMessage>, GetLiveChatMessagesParams> {
  GetLiveChatMessagesUsecase(this.repository);

  final LiveRepository repository;

  @override
  Future<Either<Failure, List<LiveChatMessage>>> call(
    GetLiveChatMessagesParams params,
  ) {
    return repository.getChatMessages(params.liveId, limit: params.limit);
  }
}
