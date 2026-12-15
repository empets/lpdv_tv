import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_catalog.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/get_live_streams_usecase.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/get_live_viewer_counts_usecase.dart';

sealed class LiveStreamsEvent {
  const LiveStreamsEvent();
}

class FetchLiveStreamsEvent extends LiveStreamsEvent {
  const FetchLiveStreamsEvent();
}

@injectable
class LiveStreamsBloc extends Bloc<LiveStreamsEvent, ApiState<LiveCatalog>> {
  LiveStreamsBloc({
    required this.getLiveStreamsUsecase,
    required this.getLiveViewerCountsUsecase,
  }) : super(const ApiState.initial()) {
    on<FetchLiveStreamsEvent>(_onFetched);
  }

  final GetLiveStreamsUsecase getLiveStreamsUsecase;
  final GetLiveViewerCountsUsecase getLiveViewerCountsUsecase;

  Future<void> _onFetched(
    FetchLiveStreamsEvent event,
    Emitter<ApiState<LiveCatalog>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getLiveStreamsUsecase.call(
      const GetLiveStreamsParams(lang: 'fr'),
    );
    await result.fold(
      (failure) async => emit(ApiState.failed(failure.message)),
      (streams) async {
        final counts = await _loadViewerCounts(streams);
        emit(
          ApiState.success(LiveCatalog(streams: streams, viewerCounts: counts)),
        );
      },
    );
  }

  /// Compteurs facultatifs : en cas d'échec, le catalogue reste sans compteur.
  Future<Map<String, int>> _loadViewerCounts(List<LiveStream> streams) async {
    if (streams.isEmpty) return const <String, int>{};
    final result = await getLiveViewerCountsUsecase.call(
      streams.map((stream) => stream.id).toList(),
    );
    return result.fold((_) => const <String, int>{}, (counts) => counts);
  }
}
