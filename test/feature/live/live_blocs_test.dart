import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formz/formz.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_catalog.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_chat_message.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/request/live_chat_message_request.dart';
import 'package:lpdv_tv/feature/live/domaine/repository/live_repository.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/get_live_chat_messages_usecase.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/get_live_streams_usecase.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/get_live_viewer_counts_usecase.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/get_reminded_live_stream_ids_usecase.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/send_live_chat_message_usecase.dart';
import 'package:lpdv_tv/feature/live/domaine/usecase/set_live_reminder_usecase.dart';
import 'package:lpdv_tv/feature/live/presentation/bloc/live_chat_bloc.dart';
import 'package:lpdv_tv/feature/live/presentation/bloc/live_reminders_bloc.dart';
import 'package:lpdv_tv/feature/live/presentation/bloc/live_streams_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockLiveRepository extends Mock implements LiveRepository {}

const _failure = NetworkFailure(message: 'Pas de connexion internet.');
final _stream = LiveStream(
  id: 'live-1',
  slug: 'culte',
  title: 'Culte',
  streamUrl: 'https://cdn.example.test/live.m3u8',
  isAudioOnly: false,
  startAt: '2026-12-20T09:00:00.000Z',
  isActive: true,
  status: LiveStreamStatus.live,
);
final _message = LiveChatMessage(
  id: 'm-1',
  liveId: 'live-1',
  userId: 'u-1',
  userName: 'Jean',
  body: 'Amen',
  createdAt: '2026-12-20T09:01:00.000Z',
);

void main() {
  late MockLiveRepository repository;

  setUpAll(() {
    registerFallbackValue(LiveStreamFilter.live);
    registerFallbackValue(<String>[]);
  });

  setUp(() {
    repository = MockLiveRepository();
  });

  group('LiveStreamsBloc', () {
    blocTest<LiveStreamsBloc, ApiState<LiveCatalog>>(
      'emits catalog with viewer counts on success',
      build: () {
        when(
          () => repository.getLiveStreams(
            status: any(named: 'status'),
            lang: any(named: 'lang'),
          ),
        ).thenAnswer((_) async => Right([_stream]));
        when(
          () => repository.getViewerCounts(['live-1']),
        ).thenAnswer((_) async => const Right({'live-1': 12}));
        return LiveStreamsBloc(
          getLiveStreamsUsecase: GetLiveStreamsUsecase(repository),
          getLiveViewerCountsUsecase: GetLiveViewerCountsUsecase(repository),
        );
      },
      act: (bloc) => bloc.add(const FetchLiveStreamsEvent()),
      expect: () => [
        const ApiState<LiveCatalog>.load(),
        isA<SuccessState<LiveCatalog>>().having(
          (state) => state.data.viewerCounts,
          'viewerCounts',
          {'live-1': 12},
        ),
      ],
    );

    blocTest<LiveStreamsBloc, ApiState<LiveCatalog>>(
      'keeps catalog without counts when viewer counts fail',
      build: () {
        when(
          () => repository.getLiveStreams(
            status: any(named: 'status'),
            lang: any(named: 'lang'),
          ),
        ).thenAnswer((_) async => Right([_stream]));
        when(
          () => repository.getViewerCounts(any()),
        ).thenAnswer((_) async => const Left(_failure));
        return LiveStreamsBloc(
          getLiveStreamsUsecase: GetLiveStreamsUsecase(repository),
          getLiveViewerCountsUsecase: GetLiveViewerCountsUsecase(repository),
        );
      },
      act: (bloc) => bloc.add(const FetchLiveStreamsEvent()),
      expect: () => [
        const ApiState<LiveCatalog>.load(),
        isA<SuccessState<LiveCatalog>>().having(
          (state) => state.data.viewerCounts,
          'viewerCounts',
          isEmpty,
        ),
      ],
    );

    blocTest<LiveStreamsBloc, ApiState<LiveCatalog>>(
      'emits failed state when catalog request fails',
      build: () {
        when(
          () => repository.getLiveStreams(
            status: any(named: 'status'),
            lang: any(named: 'lang'),
          ),
        ).thenAnswer((_) async => const Left(_failure));
        return LiveStreamsBloc(
          getLiveStreamsUsecase: GetLiveStreamsUsecase(repository),
          getLiveViewerCountsUsecase: GetLiveViewerCountsUsecase(repository),
        );
      },
      act: (bloc) => bloc.add(const FetchLiveStreamsEvent()),
      expect: () => [
        const ApiState<LiveCatalog>.load(),
        const ApiState<LiveCatalog>.failed('Pas de connexion internet.'),
      ],
    );
  });

  group('LiveRemindersBloc', () {
    blocTest<LiveRemindersBloc, ApiState<Set<String>>>(
      'adds the live id when the API confirms the reminder',
      build: () {
        when(
          () => repository.getRemindedLiveStreamIds(),
        ).thenAnswer((_) async => const Right(<String>{}));
        when(
          () => repository.setReminder('live-1'),
        ).thenAnswer((_) async => const Right(true));
        return LiveRemindersBloc(
          getRemindedLiveStreamIdsUsecase: GetRemindedLiveStreamIdsUsecase(
            repository,
          ),
          setLiveReminderUsecase: SetLiveReminderUsecase(repository),
        );
      },
      act: (bloc) {
        bloc.add(const FetchLiveRemindersEvent());
        bloc.add(const ToggleLiveReminderEvent('live-1'));
      },
      skip: 2,
      expect: () => [
        isA<SuccessState<Set<String>>>().having(
          (state) => state.data,
          'reminded',
          {'live-1'},
        ),
      ],
    );

    blocTest<LiveRemindersBloc, ApiState<Set<String>>>(
      'keeps previous reminders and reports error when toggle fails',
      build: () {
        when(
          () => repository.getRemindedLiveStreamIds(),
        ).thenAnswer((_) async => const Right(<String>{'other'}));
        when(
          () => repository.setReminder('live-1'),
        ).thenAnswer((_) async => const Left(_failure));
        return LiveRemindersBloc(
          getRemindedLiveStreamIdsUsecase: GetRemindedLiveStreamIdsUsecase(
            repository,
          ),
          setLiveReminderUsecase: SetLiveReminderUsecase(repository),
        );
      },
      act: (bloc) {
        bloc.add(const FetchLiveRemindersEvent());
        bloc.add(const ToggleLiveReminderEvent('live-1'));
      },
      skip: 2,
      expect: () => [
        isA<SuccessState<Set<String>>>()
            .having((state) => state.data, 'reminded', {'other'})
            .having((state) => state.error, 'error', _failure.message),
      ],
    );
  });

  group('LiveChatBloc', () {
    final request = LiveChatMessageRequest(liveId: 'live-1', body: 'Amen');

    blocTest<LiveChatBloc, ApiState<List<LiveChatMessage>>>(
      'sends the message then reloads history with success status',
      build: () {
        when(
          () => repository.sendChatMessage(request),
        ).thenAnswer((_) async => const Right(unit));
        when(
          () =>
              repository.getChatMessages('live-1', limit: any(named: 'limit')),
        ).thenAnswer((_) async => Right([_message]));
        return LiveChatBloc(
          getLiveChatMessagesUsecase: GetLiveChatMessagesUsecase(repository),
          sendLiveChatMessageUsecase: SendLiveChatMessageUsecase(repository),
        );
      },
      act: (bloc) => bloc.add(
        const SendLiveChatMessageEvent(liveId: 'live-1', body: 'Amen'),
      ),
      expect: () => [
        isA<SuccessState<List<LiveChatMessage>>>().having(
          (state) => state.status,
          'status',
          FormzSubmissionStatus.inProgress,
        ),
        isA<SuccessState<List<LiveChatMessage>>>()
            .having((state) => state.data, 'messages', [_message])
            .having(
              (state) => state.status,
              'status',
              FormzSubmissionStatus.success,
            ),
      ],
    );

    blocTest<LiveChatBloc, ApiState<List<LiveChatMessage>>>(
      'reports send failure with error and keeps history',
      build: () {
        when(
          () => repository.sendChatMessage(request),
        ).thenAnswer((_) async => const Left(_failure));
        return LiveChatBloc(
          getLiveChatMessagesUsecase: GetLiveChatMessagesUsecase(repository),
          sendLiveChatMessageUsecase: SendLiveChatMessageUsecase(repository),
        );
      },
      act: (bloc) => bloc.add(
        const SendLiveChatMessageEvent(liveId: 'live-1', body: 'Amen'),
      ),
      expect: () => [
        isA<SuccessState<List<LiveChatMessage>>>().having(
          (state) => state.status,
          'status',
          FormzSubmissionStatus.inProgress,
        ),
        isA<SuccessState<List<LiveChatMessage>>>()
            .having(
              (state) => state.status,
              'status',
              FormzSubmissionStatus.failure,
            )
            .having((state) => state.error, 'error', _failure.message),
      ],
    );
  });
}
