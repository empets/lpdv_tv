import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/request/live_chat_message_request.dart';
import 'package:lpdv_tv/feature/live/domaine/repository/live_repository.dart';

@lazySingleton
class SendLiveChatMessageUsecase
    implements UseCase<Unit, LiveChatMessageRequest> {
  SendLiveChatMessageUsecase(this.repository);

  final LiveRepository repository;

  @override
  Future<Either<Failure, Unit>> call(LiveChatMessageRequest params) {
    return repository.sendChatMessage(params);
  }
}
