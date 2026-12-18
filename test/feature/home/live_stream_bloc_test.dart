import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/live_stream_bloc.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/get_live_streams_usecase.dart';
import 'package:mocktail/mocktail.dart';

class MockGetLiveStreamsUsecase extends Mock implements GetLiveStreamsUsecase {}

const _failure = NetworkFailure(message: 'Pas de connexion internet.');

final _liveStream = LiveStream(
  id: 'live-1',
  slug: 'culte',
  title: 'Culte du dimanche',
  streamUrl: 'https://cdn.example.test/live.m3u8',
  isAudioOnly: false,
  startAt: '2026-12-20T09:00:00.000Z',
  isActive: true,
  status: LiveStreamStatus.live,
  thumbnailUrl: 'https://cdn.example.test/thumb.jpg',
  description: 'Culte en direct',
);

void main() {
  late MockGetLiveStreamsUsecase usecase;

  setUp(() {
    usecase = MockGetLiveStreamsUsecase();
    registerFallbackValue(
      const GetLiveStreamsParams(status: LiveStreamFilter.live),
    );
  });

  group('LiveStreamBloc', () {
    blocTest<LiveStreamBloc, ApiState<List<LiveStream>>>(
      'emits the active live stream when one is live',
      build: () {
        when(
          () => usecase.call(any()),
        ).thenAnswer((_) async => Right([_liveStream]));
        return LiveStreamBloc(getLiveStreamsUsecase: usecase);
      },
      act: (bloc) => bloc.add(const FetchLiveStreamsEvent()),
      expect: () => [
        const ApiState<List<LiveStream>>.load(),
        ApiState<List<LiveStream>>.success([_liveStream]),
      ],
    );

    blocTest<LiveStreamBloc, ApiState<List<LiveStream>>>(
      'emits an empty list when no stream is live',
      build: () {
        when(
          () => usecase.call(any()),
        ).thenAnswer((_) async => const Right([]));
        return LiveStreamBloc(getLiveStreamsUsecase: usecase);
      },
      act: (bloc) => bloc.add(const FetchLiveStreamsEvent()),
      expect: () => [
        const ApiState<List<LiveStream>>.load(),
        const ApiState<List<LiveStream>>.success([]),
      ],
    );

    blocTest<LiveStreamBloc, ApiState<List<LiveStream>>>(
      'emits failed state when the request fails',
      build: () {
        when(
          () => usecase.call(any()),
        ).thenAnswer((_) async => const Left(_failure));
        return LiveStreamBloc(getLiveStreamsUsecase: usecase);
      },
      act: (bloc) => bloc.add(const FetchLiveStreamsEvent()),
      expect: () => [
        const ApiState<List<LiveStream>>.load(),
        const ApiState<List<LiveStream>>.failed('Pas de connexion internet.'),
      ],
    );
  });
}
