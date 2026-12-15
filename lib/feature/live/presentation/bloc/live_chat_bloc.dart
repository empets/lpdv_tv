import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_chat_message.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/request/live_chat_message_request.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/get_live_chat_messages_usecase.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/send_live_chat_message_usecase.dart';
import 'package:lpdv_tv/feature/live/presentation/live_api_state.dart';

sealed class LiveChatEvent {
  const LiveChatEvent();
}

class FetchLiveChatEvent extends LiveChatEvent {
  const FetchLiveChatEvent(this.liveId);

  final String liveId;
}

class SendLiveChatMessageEvent extends LiveChatEvent {
  const SendLiveChatMessageEvent({required this.liveId, required this.body});

  final String liveId;
  final String body;
}

/// Chat d'un direct. Le statut d'envoi est porté par `SuccessState.status`
/// (`inProgress`, `success`, `failure`) ; l'erreur par `SuccessState.error`.
@injectable
class LiveChatBloc
    extends Bloc<LiveChatEvent, ApiState<List<LiveChatMessage>>> {
  LiveChatBloc({
    required this.getLiveChatMessagesUsecase,
    required this.sendLiveChatMessageUsecase,
  }) : super(const ApiState.initial()) {
    on<FetchLiveChatEvent>(_onFetched);
    on<SendLiveChatMessageEvent>(_onSent);
  }

  final GetLiveChatMessagesUsecase getLiveChatMessagesUsecase;
  final SendLiveChatMessageUsecase sendLiveChatMessageUsecase;

  Future<void> _onFetched(
    FetchLiveChatEvent event,
    Emitter<ApiState<List<LiveChatMessage>>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getLiveChatMessagesUsecase.call(
      GetLiveChatMessagesParams(liveId: event.liveId),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (messages) => emit(ApiState.success(messages)),
    );
  }

  Future<void> _onSent(
    SendLiveChatMessageEvent event,
    Emitter<ApiState<List<LiveChatMessage>>> emit,
  ) async {
    final current = asSuccess(state)?.data ?? const <LiveChatMessage>[];
    emit(ApiState.success(current, status: FormzSubmissionStatus.inProgress));

    final sent = await sendLiveChatMessageUsecase.call(
      LiveChatMessageRequest(liveId: event.liveId, body: event.body),
    );
    await sent.fold(
      (failure) async => emit(
        ApiState.success(
          current,
          status: FormzSubmissionStatus.failure,
          error: failure.message,
        ),
      ),
      (_) async {
        final refreshed = await getLiveChatMessagesUsecase.call(
          GetLiveChatMessagesParams(liveId: event.liveId),
        );
        final messages = refreshed.fold((_) => current, (list) => list);
        emit(ApiState.success(messages, status: FormzSubmissionStatus.success));
      },
    );
  }
}
