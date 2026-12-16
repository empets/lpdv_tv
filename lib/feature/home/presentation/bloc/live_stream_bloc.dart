import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/get_live_streams_usecase.dart';

sealed class LiveStreamEvent {
  const LiveStreamEvent();
}

class FetchLiveStreamsEvent extends LiveStreamEvent {
  const FetchLiveStreamsEvent();
}

@injectable
class LiveStreamBloc
    extends Bloc<LiveStreamEvent, ApiState<List<LiveStream>>> {
  LiveStreamBloc({required this.getLiveStreamsUsecase})
    : super(const ApiState.initial()) {
    on<FetchLiveStreamsEvent>(_onLiveStreamsLoaded);
  }

  final GetLiveStreamsUsecase getLiveStreamsUsecase;

  Future<void> _onLiveStreamsLoaded(
    FetchLiveStreamsEvent event,
    Emitter<ApiState<List<LiveStream>>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getLiveStreamsUsecase.call(
      const GetLiveStreamsParams(status: LiveStreamFilter.live),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (streams) => emit(ApiState.success(streams)),
    );
  }
}
