import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/get_reminded_live_stream_ids_usecase.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/set_live_reminder_usecase.dart';
import 'package:lpdv_tv/feature/live/presentation/live_api_state.dart';

sealed class LiveRemindersEvent {
  const LiveRemindersEvent();
}

class FetchLiveRemindersEvent extends LiveRemindersEvent {
  const FetchLiveRemindersEvent();
}

class ToggleLiveReminderEvent extends LiveRemindersEvent {
  const ToggleLiveReminderEvent(this.liveId);

  final String liveId;
}

/// Ids des directs avec rappel actif. Un échec de bascule garde l'ensemble
/// précédent et renseigne `SuccessState.error`.
@injectable
class LiveRemindersBloc
    extends Bloc<LiveRemindersEvent, ApiState<Set<String>>> {
  LiveRemindersBloc({
    required this.getRemindedLiveStreamIdsUsecase,
    required this.setLiveReminderUsecase,
  }) : super(const ApiState.initial()) {
    on<FetchLiveRemindersEvent>(_onFetched);
    on<ToggleLiveReminderEvent>(_onToggled);
  }

  final GetRemindedLiveStreamIdsUsecase getRemindedLiveStreamIdsUsecase;
  final SetLiveReminderUsecase setLiveReminderUsecase;

  Future<void> _onFetched(
    FetchLiveRemindersEvent event,
    Emitter<ApiState<Set<String>>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getRemindedLiveStreamIdsUsecase.call(null);
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (ids) => emit(ApiState.success(ids)),
    );
  }

  Future<void> _onToggled(
    ToggleLiveReminderEvent event,
    Emitter<ApiState<Set<String>>> emit,
  ) async {
    final current = asSuccess(state)?.data ?? const <String>{};
    final result = await setLiveReminderUsecase.call(event.liveId);
    result.fold(
      (failure) => emit(ApiState.success(current, error: failure.message)),
      (reminded) {
        final next = {...current};
        if (reminded) {
          next.add(event.liveId);
        } else {
          next.remove(event.liveId);
        }
        emit(ApiState.success(next));
      },
    );
  }
}
