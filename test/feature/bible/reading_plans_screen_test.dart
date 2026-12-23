import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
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
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plans_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/reading_plan_detail_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/reading_plans_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockBibleRepository extends Mock implements BibleRepository {}

ReadingPlanSummary _summary({ReadingPlanSummaryProgress? progress}) =>
    ReadingPlanSummary(
      id: 'p1',
      slug: 'bible-en-1-an',
      title: 'La Bible en 1 an',
      description: 'Lecture quotidienne',
      durationDays: 365,
      progress: progress,
    );

ReadingPlanDetail _detail({ReadingPlanProgress? progress}) => ReadingPlanDetail(
  id: 'p1',
  slug: 'bible-en-1-an',
  title: 'La Bible en 1 an',
  description: 'Lecture quotidienne',
  durationDays: 2,
  days: [
    ReadingPlanDay(
      dayNumber: 1,
      title: 'Création',
      references: [ReadingPlanRef(book: 'GEN', chapters: '1-2')],
      notes: 'Prendre son temps',
    ),
    ReadingPlanDay(dayNumber: 2, title: 'Alliance'),
  ],
  userProgress: progress,
);

void main() {
  late _MockBibleRepository repository;

  setUp(() async {
    await getIt.reset();
    repository = _MockBibleRepository();
    getIt.registerFactory<ReadingPlansBloc>(
      () => ReadingPlansBloc(
        getReadingPlansUsecase: GetReadingPlansUsecase(repository),
      ),
    );
    getIt.registerFactory<ReadingPlanDetailBloc>(
      () => ReadingPlanDetailBloc(
        getReadingPlanUsecase: GetReadingPlanUsecase(repository),
        startReadingPlanUsecase: StartReadingPlanUsecase(repository),
        markReadingPlanDayUsecase: MarkReadingPlanDayUsecase(repository),
      ),
    );
  });

  tearDown(() async => getIt.reset());

  Widget app(Widget home) => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(home: home),
  );

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<void> pumpPlans(WidgetTester tester) async {
    setPhoneSize(tester);
    await tester.pumpWidget(app(const ReadingPlansScreen()));
    await tester.pumpAndSettle();
  }

  Future<void> pumpDetail(
    WidgetTester tester, {
    ReadingPlanSummary? plan,
  }) async {
    setPhoneSize(tester);
    await tester.pumpWidget(
      app(ReadingPlanDetailScreen(plan: plan ?? _summary())),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('plans list displays title, duration and progress', (
    tester,
  ) async {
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
    await pumpPlans(tester);

    expect(find.text('La Bible en 1 an'), findsOneWidget);
    expect(find.text('Lecture quotidienne'), findsOneWidget);
    expect(find.text('365 jours'), findsOneWidget);
    expect(find.text('Jour 12 · 11/365 jours lus'), findsOneWidget);
  });

  testWidgets('plans list shows an empty state', (tester) async {
    when(() => repository.getReadingPlans()).thenAnswer(
      (_) async => const Right(<ReadingPlanSummary>[]),
    );
    await pumpPlans(tester);

    expect(
      find.text('Aucun plan de lecture disponible.'),
      findsOneWidget,
    );
  });

  testWidgets('plans list shows an error with retry', (tester) async {
    when(() => repository.getReadingPlans()).thenAnswer(
      (_) async => const Left(NetworkFailure(message: 'Erreur réseau')),
    );
    await pumpPlans(tester);

    expect(find.text('Erreur réseau'), findsOneWidget);
    expect(find.text('Réessayer'), findsOneWidget);
  });

  testWidgets('opening a plan shows its detail and refreshes on return', (
    tester,
  ) async {
    when(() => repository.getReadingPlans()).thenAnswer(
      (_) async => Right([_summary()]),
    );
    when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
      (_) async => Right(_detail()),
    );
    await pumpPlans(tester);

    await tester.tap(find.text('La Bible en 1 an'));
    await tester.pumpAndSettle();

    expect(find.text('GEN 1-2'), findsOneWidget);
    expect(find.text('Jour 1 · Création'), findsOneWidget);
    expect(find.text('Prendre son temps'), findsOneWidget);
    expect(find.text('Commencer'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    verify(() => repository.getReadingPlans()).called(2);
  });

  testWidgets('starting a plan shows progress and enables day validation', (
    tester,
  ) async {
    when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
      (_) async => Right(_detail()),
    );
    when(() => repository.startReadingPlan('bible-en-1-an')).thenAnswer(
      (_) async => Right(
        ReadingPlanProgress(currentDay: 1, completedDays: []),
      ),
    );
    await pumpDetail(tester);

    await tester.tap(find.text('Commencer'));
    await tester.pumpAndSettle();

    expect(find.text('Commencer'), findsNothing);
    expect(find.text('0/2 jours complétés · Jour courant : 1'), findsOneWidget);
    expect(find.text('Marquer comme lu'), findsNWidgets(2));
  });

  testWidgets('marking a day completed calls the API and shows Lu', (
    tester,
  ) async {
    when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
      (_) async => Right(
        _detail(
          progress: ReadingPlanProgress(currentDay: 1, completedDays: []),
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
    await pumpDetail(tester);

    expect(find.text('Marquer comme lu'), findsNWidgets(2));
    await tester.tap(find.text('Marquer comme lu').first);
    await tester.pumpAndSettle();

    expect(find.text('Lu'), findsOneWidget);
    expect(find.text('1/2 jours complétés · Jour courant : 2'), findsOneWidget);
    verify(
      () => repository.markReadingPlanDay('bible-en-1-an', 1),
    ).called(1);
  });

  testWidgets('completed days are displayed as read without action', (
    tester,
  ) async {
    when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
      (_) async => Right(
        _detail(
          progress: ReadingPlanProgress(currentDay: 2, completedDays: [1]),
        ),
      ),
    );
    await pumpDetail(tester);

    expect(find.text('Lu'), findsOneWidget);
    expect(find.text('Marquer comme lu'), findsOneWidget);
  });

  testWidgets('detail error shows a retry action', (tester) async {
    when(() => repository.getReadingPlan('bible-en-1-an')).thenAnswer(
      (_) async => const Left(NetworkFailure(message: 'Erreur réseau')),
    );
    await pumpDetail(tester);

    expect(find.text('Erreur réseau'), findsOneWidget);
    expect(find.text('Réessayer'), findsOneWidget);
  });
}
