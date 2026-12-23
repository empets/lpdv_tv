import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_day.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_detail.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_progress.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_ref.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_summary.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_reading_plan_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_reading_plans_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/mark_reading_plan_day_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/start_reading_plan_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plan_detail_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plan_detail_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plan_detail_state.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plans_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockBibleRepository extends Mock implements BibleRepository {}

ReadingPlanSummary _summary({
  String slug = 'bible-en-1-an',
  ReadingPlanSummaryProgress? progress,
}) => ReadingPlanSummary(
  id: 'p1',
  slug: slug,
  title: 'La Bible en 1 an',
  description: 'Lecture quotidienne',
  durationDays: 365,
  progress: progress,
);

ReadingPlanDetail _detail({ReadingPlanProgress? progress}) => ReadingPlanDetail(
  id: 'p1',
  slug: 'bible-en-1-an',
  title: 'La Bible en 1 an',
  durationDays: 2,
  days: [
    ReadingPlanDay(
      dayNumber: 1,
      title: 'Jour 1',
      references: [ReadingPlanRef(book: 'GEN', chapters: '1-2')],
    ),
    ReadingPlanDay(dayNumber: 2, title: 'Jour 2'),
  ],
  userProgress: progress,
);

void main() {
  late _MockBibleRepository repository;

  setUp(() => repository = _MockBibleRepository());

  group('ReadingPlansBloc', () {
    ReadingPlansBloc createListBloc() => ReadingPlansBloc(
      getReadingPlansUsecase: GetReadingPlansUsecase(repository),
    );

    blocTest<ReadingPlansBloc, ApiState<List<ReadingPlanSummary>>>(
      'loads plans with their progress',
      build: () {
        when(() => repository.getReadingPlans()).thenAnswer(
          (_) async => Right([
            _summary(
              progress: ReadingPlanSummaryProgress(
                currentDay: 12,
                completedCount: 11,
              ),
            ),
          ]),
        );
        return createListBloc();
      },
      act: (bloc) => bloc.add(const FetchReadingPlansEvent()),
      expect: () => [
        const ApiState<List<ReadingPlanSummary>>.load(),
        isA<SuccessState<List<ReadingPlanSummary>>>().having(
          (state) => state.data.single.progress?.completedCount,
          'completedCount',
          11,
        ),
      ],
    );

    blocTest<ReadingPlansBloc, ApiState<List<ReadingPlanSummary>>>(
      'reports a list failure',
      build: () {
        when(() => repository.getReadingPlans()).thenAnswer(
          (_) async => const Left(NetworkFailure(message: 'Réseau')),
        );
        return createListBloc();
      },
      act: (bloc) => bloc.add(const FetchReadingPlansEvent()),
      expect: () => [
        const ApiState<List<ReadingPlanSummary>>.load(),
        isA<FailedState<List<ReadingPlanSummary>>>(),
      ],
    );

    blocTest<ReadingPlansBloc, ApiState<List<ReadingPlanSummary>>>(
      'refresh reloads the plans',
      build: () {
        when(() => repository.getReadingPlans()).thenAnswer(
          (_) async => Right([_summary()]),
        );
        return createListBloc();
      },
      act: (bloc) => bloc.add(const RefreshReadingPlansEvent()),
      expect: () => [
        const ApiState<List<ReadingPlanSummary>>.load(),
        isA<SuccessState<List<ReadingPlanSummary>>>(),
      ],
    );
  });

  group('ReadingPlanDetailBloc', () {
    ReadingPlanDetailBloc createDetailBloc() => ReadingPlanDetailBloc(
      getReadingPlanUsecase: GetReadingPlanUsecase(repository),
      startReadingPlanUsecase: StartReadingPlanUsecase(repository),
      markReadingPlanDayUsecase: MarkReadingPlanDayUsecase(repository),
    );

    blocTest<ReadingPlanDetailBloc, ReadingPlanDetailState>(
      'loads the plan detail',
      build: () {
        when(
          () => repository.getReadingPlan('bible-en-1-an'),
        ).thenAnswer((_) async => Right(_detail()));
        return createDetailBloc();
      },
      act: (bloc) => bloc.add(const FetchReadingPlanEvent('bible-en-1-an')),
      expect: () => [
        isA<ReadingPlanDetailState>().having(
          (state) => state.detail,
          'detail',
          isA<LoadState<ReadingPlanDetail>>(),
        ),
        isA<ReadingPlanDetailState>().having(
          (state) => state.detail,
          'detail',
          isA<SuccessState<ReadingPlanDetail>>().having(
            (success) => success.data.days.length,
            'days',
            2,
          ),
        ),
      ],
    );

    blocTest<ReadingPlanDetailBloc, ReadingPlanDetailState>(
      'reports a detail failure',
      build: () {
        when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
          (_) async => const Left(NetworkFailure(message: 'Réseau')),
        );
        return createDetailBloc();
      },
      act: (bloc) => bloc.add(const FetchReadingPlanEvent('bible-en-1-an')),
      expect: () => [
        isA<ReadingPlanDetailState>(),
        isA<ReadingPlanDetailState>().having(
          (state) => state.detail,
          'detail',
          isA<FailedState<ReadingPlanDetail>>(),
        ),
      ],
    );

    blocTest<ReadingPlanDetailBloc, ReadingPlanDetailState>(
      'starts a plan and applies the returned progress',
      build: () {
        when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
          (_) async => Right(_detail()),
        );
        when(() => repository.startReadingPlan('bible-en-1-an')).thenAnswer(
          (_) async => Right(
            ReadingPlanProgress(currentDay: 1, completedDays: const []),
          ),
        );
        return createDetailBloc();
      },
      act: (bloc) async {
        bloc.add(const FetchReadingPlanEvent('bible-en-1-an'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StartReadingPlanEvent('bible-en-1-an'));
      },
      skip: 2,
      expect: () => [
        isA<ReadingPlanDetailState>().having(
          (state) => state.isStarting,
          'isStarting',
          isTrue,
        ),
        isA<ReadingPlanDetailState>()
            .having((state) => state.isStarting, 'isStarting', isFalse)
            .having(
              (state) => state.detail,
              'detail with progress',
              isA<SuccessState<ReadingPlanDetail>>().having(
                (success) => success.data.userProgress?.currentDay,
                'currentDay',
                1,
              ),
            ),
      ],
    );

    blocTest<ReadingPlanDetailBloc, ReadingPlanDetailState>(
      'start failure keeps the plan unstarted and reports the error',
      build: () {
        when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
          (_) async => Right(_detail()),
        );
        when(() => repository.startReadingPlan('bible-en-1-an')).thenAnswer(
          (_) async => const Left(NetworkFailure(message: 'Réseau')),
        );
        return createDetailBloc();
      },
      act: (bloc) async {
        bloc.add(const FetchReadingPlanEvent('bible-en-1-an'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StartReadingPlanEvent('bible-en-1-an'));
      },
      skip: 2,
      expect: () => [
        isA<ReadingPlanDetailState>().having(
          (state) => state.isStarting,
          'isStarting',
          isTrue,
        ),
        isA<ReadingPlanDetailState>()
            .having((state) => state.isStarting, 'isStarting', isFalse)
            .having((state) => state.actionError, 'error', 'Réseau')
            .having(
              (state) => state.detail,
              'detail kept unstarted',
              isA<SuccessState<ReadingPlanDetail>>().having(
                (success) => success.data.userProgress,
                'userProgress',
                isNull,
              ),
            ),
      ],
    );

    blocTest<ReadingPlanDetailBloc, ReadingPlanDetailState>(
      'marks a day as read and replaces the progression',
      build: () {
        when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
          (_) async => Right(
            _detail(
              progress: ReadingPlanProgress(
                currentDay: 1,
                completedDays: [],
              ),
            ),
          ),
        );
        when(
          () => repository.markReadingPlanDay('bible-en-1-an', 1),
        ).thenAnswer(
          (_) async => Right(
            ReadingPlanProgress(currentDay: 2, completedDays: [1]),
          ),
        );
        return createDetailBloc();
      },
      act: (bloc) async {
        bloc.add(const FetchReadingPlanEvent('bible-en-1-an'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(
          const MarkReadingPlanDayEvent(slug: 'bible-en-1-an', dayNumber: 1),
        );
      },
      skip: 2,
      expect: () => [
        isA<ReadingPlanDetailState>().having(
          (state) => state.pendingDays,
          'pending',
          {1},
        ),
        isA<ReadingPlanDetailState>()
            .having((state) => state.pendingDays, 'pending cleared', isEmpty)
            .having(
              (state) => state.detail,
              'updated detail',
              isA<SuccessState<ReadingPlanDetail>>().having(
                (success) => success.data.userProgress?.completedDays,
                'completedDays',
                [1],
              ),
            ),
      ],
    );

    blocTest<ReadingPlanDetailBloc, ReadingPlanDetailState>(
      'an already completed day is not sent again',
      build: () {
        when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
          (_) async => Right(
            _detail(
              progress: ReadingPlanProgress(
                currentDay: 2,
                completedDays: [1],
              ),
            ),
          ),
        );
        return createDetailBloc();
      },
      act: (bloc) async {
        bloc.add(const FetchReadingPlanEvent('bible-en-1-an'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(
          const MarkReadingPlanDayEvent(slug: 'bible-en-1-an', dayNumber: 1),
        );
      },
      skip: 2,
      expect: () => <ReadingPlanDetailState>[],
      verify: (_) {
        verifyNever(
          () => repository.markReadingPlanDay(any(), any()),
        );
      },
    );

    blocTest<ReadingPlanDetailBloc, ReadingPlanDetailState>(
      'marking a day on an unstarted plan is ignored',
      build: () {
        when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
          (_) async => Right(_detail()),
        );
        return createDetailBloc();
      },
      act: (bloc) async {
        bloc.add(const FetchReadingPlanEvent('bible-en-1-an'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(
          const MarkReadingPlanDayEvent(slug: 'bible-en-1-an', dayNumber: 1),
        );
      },
      skip: 2,
      expect: () => <ReadingPlanDetailState>[],
      verify: (_) {
        verifyNever(
          () => repository.markReadingPlanDay(any(), any()),
        );
      },
    );

    blocTest<ReadingPlanDetailBloc, ReadingPlanDetailState>(
      'marking day failure keeps the previous progression and reports the error',
      build: () {
        when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
          (_) async => Right(
            _detail(
              progress: ReadingPlanProgress(
                currentDay: 1,
                completedDays: [],
              ),
            ),
          ),
        );
        when(
          () => repository.markReadingPlanDay('bible-en-1-an', 1),
        ).thenAnswer(
          (_) async => const Left(NetworkFailure(message: 'Réseau')),
        );
        return createDetailBloc();
      },
      act: (bloc) async {
        bloc.add(const FetchReadingPlanEvent('bible-en-1-an'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(
          const MarkReadingPlanDayEvent(slug: 'bible-en-1-an', dayNumber: 1),
        );
      },
      skip: 2,
      expect: () => [
        isA<ReadingPlanDetailState>().having(
          (state) => state.pendingDays,
          'pending',
          {1},
        ),
        isA<ReadingPlanDetailState>()
            .having((state) => state.pendingDays, 'pending cleared', isEmpty)
            .having((state) => state.actionError, 'error', 'Réseau')
            .having(
              (state) => state.detail,
              'previous progression',
              isA<SuccessState<ReadingPlanDetail>>().having(
                (success) => success.data.userProgress?.completedDays,
                'completedDays',
                isEmpty,
              ),
            ),
      ],
    );
  });
}
