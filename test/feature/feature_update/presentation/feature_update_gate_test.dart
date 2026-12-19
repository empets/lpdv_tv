import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/repository/feature_update_repository.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/usecase/check_feature_update_usecase.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/usecase/mark_feature_update_seen_usecase.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/bloc/feature_update_bloc.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/bloc/feature_update_event.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/page/feature_update_blocking_screen.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/page/feature_update_gate.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/page/feature_update_optional_dialog.dart';
import 'package:mocktail/mocktail.dart';

class _MockFeatureUpdateRepository extends Mock
    implements FeatureUpdateRepository {}

void main() {
  late _MockFeatureUpdateRepository repository;
  late FeatureUpdateBloc bloc;

  const optionalUpdate = FeatureUpdate(
    id: 'feature-optional',
    title: 'Nouveau lecteur',
    description: 'Une nouvelle expérience de lecture.',
    isRequired: false,
  );
  const requiredUpdate = FeatureUpdate(
    id: 'feature-required',
    title: 'Mise à jour requise',
    description: 'Cette version doit être installée.',
    isRequired: true,
  );

  /// À créer dans le corps du test : hors de la zone fake-async, le bloc ne
  /// traiterait jamais ses événements.
  FeatureUpdateBloc createBloc() {
    repository = _MockFeatureUpdateRepository();
    return FeatureUpdateBloc(
      checkFeatureUpdateUseCase: CheckFeatureUpdateUseCase(repository),
      markFeatureUpdateSeenUsecase: MarkFeatureUpdateSeenUsecase(repository),
    );
  }

  tearDown(() => bloc.close());

  Future<void> pumpGate(WidgetTester tester) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, child) => MaterialApp(
          navigatorKey: navigatorKey,
          home: FeatureUpdateGate(
            bloc: bloc,
            navigatorKey: navigatorKey,
            child: const Scaffold(body: Text('contenu de l app')),
          ),
        ),
      ),
    );
    bloc.add(const FeatureUpdateCheckRequested());
    await tester.pumpAndSettle();
  }

  testWidgets('nothing is displayed when there is no announcement', (
    tester,
  ) async {
    bloc = createBloc();
    when(
      () => repository.checkFeatureUpdate(),
    ).thenAnswer((_) async => Right(null));

    await pumpGate(tester);

    expect(find.text('contenu de l app'), findsOneWidget);
    expect(find.byType(FeatureUpdateOptionalDialog), findsNothing);
    expect(find.byType(FeatureUpdateBlockingScreen), findsNothing);
  });

  testWidgets('an optional announcement shows a dismissable dialog once', (
    tester,
  ) async {
    bloc = createBloc();
    when(
      () => repository.checkFeatureUpdate(),
    ).thenAnswer((_) async => Right(optionalUpdate));
    when(
      () => repository.markFeatureUpdateSeen('feature-optional'),
    ).thenAnswer((_) async => Right(true));

    await pumpGate(tester);

    expect(find.byType(FeatureUpdateOptionalDialog), findsOneWidget);
    expect(find.text('contenu de l app'), findsOneWidget);

    await tester.tap(find.text('Plus tard'));
    await tester.pumpAndSettle();

    expect(find.byType(FeatureUpdateOptionalDialog), findsNothing);
    expect(find.text('contenu de l app'), findsOneWidget);
    verify(
      () => repository.markFeatureUpdateSeen('feature-optional'),
    ).called(1);
  });

  testWidgets('closing the optional dialog outside marks it as seen', (
    tester,
  ) async {
    bloc = createBloc();
    when(
      () => repository.checkFeatureUpdate(),
    ).thenAnswer((_) async => Right(optionalUpdate));
    when(
      () => repository.markFeatureUpdateSeen('feature-optional'),
    ).thenAnswer((_) async => Right(true));

    await pumpGate(tester);

    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    expect(find.byType(FeatureUpdateOptionalDialog), findsNothing);
    verify(
      () => repository.markFeatureUpdateSeen('feature-optional'),
    ).called(1);
  });

  testWidgets('a required announcement blocks the app until the action', (
    tester,
  ) async {
    bloc = createBloc();
    when(
      () => repository.checkFeatureUpdate(),
    ).thenAnswer((_) async => Right(requiredUpdate));
    when(
      () => repository.markFeatureUpdateSeen('feature-required'),
    ).thenAnswer((_) async => Right(true));

    await pumpGate(tester);

    expect(find.byType(FeatureUpdateBlockingScreen), findsOneWidget);
    expect(find.text('contenu de l app'), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(FeatureUpdateBlockingScreen), findsOneWidget);

    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();

    expect(find.byType(FeatureUpdateBlockingScreen), findsNothing);
    expect(find.text('contenu de l app'), findsOneWidget);
    verify(
      () => repository.markFeatureUpdateSeen('feature-required'),
    ).called(1);
  });

  testWidgets('an API error does not block the app', (tester) async {
    bloc = createBloc();
    when(() => repository.checkFeatureUpdate()).thenAnswer(
      (_) async => Left(NetworkFailure(message: 'Pas de connexion internet.')),
    );

    await pumpGate(tester);

    expect(find.text('contenu de l app'), findsOneWidget);
    expect(find.byType(FeatureUpdateBlockingScreen), findsNothing);
    expect(find.byType(FeatureUpdateOptionalDialog), findsNothing);
  });
}
