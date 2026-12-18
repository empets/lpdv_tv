import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/repository/feature_update_repository.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/usecase/check_feature_update_usecase.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/usecase/mark_feature_update_seen_usecase.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/bloc/feature_update_bloc.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/bloc/feature_update_event.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/bloc/feature_update_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockFeatureUpdateRepository extends Mock
    implements FeatureUpdateRepository {}

void main() {
  late _MockFeatureUpdateRepository repository;

  setUp(() => repository = _MockFeatureUpdateRepository());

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

  FeatureUpdateBloc createBloc() => FeatureUpdateBloc(
    checkFeatureUpdateUseCase: CheckFeatureUpdateUseCase(repository),
    markFeatureUpdateSeenUsecase: MarkFeatureUpdateSeenUsecase(repository),
  );

  group('FeatureUpdateCheckRequested', () {
    blocTest<FeatureUpdateBloc, FeatureUpdateState>(
      'emits none when there is no announcement',
      build: () {
        when(
          () => repository.checkFeatureUpdate(),
        ).thenAnswer((_) async => Right(null));
        return createBloc();
      },
      act: (bloc) => bloc.add(const FeatureUpdateCheckRequested()),
      expect: () => [const FeatureUpdateNone()],
    );

    blocTest<FeatureUpdateBloc, FeatureUpdateState>(
      'emits optional for a non-required announcement',
      build: () {
        when(
          () => repository.checkFeatureUpdate(),
        ).thenAnswer((_) async => Right(optionalUpdate));
        return createBloc();
      },
      act: (bloc) => bloc.add(const FeatureUpdateCheckRequested()),
      expect: () => [const FeatureUpdateOptional(optionalUpdate)],
    );

    blocTest<FeatureUpdateBloc, FeatureUpdateState>(
      'emits required for a required announcement',
      build: () {
        when(
          () => repository.checkFeatureUpdate(),
        ).thenAnswer((_) async => Right(requiredUpdate));
        return createBloc();
      },
      act: (bloc) => bloc.add(const FeatureUpdateCheckRequested()),
      expect: () => [const FeatureUpdateRequired(requiredUpdate)],
    );

    blocTest<FeatureUpdateBloc, FeatureUpdateState>(
      'fails open on a network failure',
      build: () {
        when(() => repository.checkFeatureUpdate()).thenAnswer(
          (_) async =>
              Left(NetworkFailure(message: 'Pas de connexion internet.')),
        );
        return createBloc();
      },
      act: (bloc) => bloc.add(const FeatureUpdateCheckRequested()),
      expect: () => [const FeatureUpdateNone()],
    );
  });

  group('FeatureUpdateDismissed', () {
    blocTest<FeatureUpdateBloc, FeatureUpdateState>(
      'marks the optional announcement as seen and emits none',
      build: () {
        when(
          () => repository.markFeatureUpdateSeen('feature-optional'),
        ).thenAnswer((_) async => Right(true));
        return createBloc();
      },
      seed: () => const FeatureUpdateOptional(optionalUpdate),
      act: (bloc) => bloc.add(const FeatureUpdateDismissed()),
      expect: () => [const FeatureUpdateNone()],
      verify: (_) {
        verify(
          () => repository.markFeatureUpdateSeen('feature-optional'),
        ).called(1);
      },
    );

    blocTest<FeatureUpdateBloc, FeatureUpdateState>(
      'emits none even when the seen flag cannot be persisted',
      build: () {
        when(
          () => repository.markFeatureUpdateSeen('feature-optional'),
        ).thenAnswer((_) async => Left(CacheFailure()));
        return createBloc();
      },
      seed: () => const FeatureUpdateOptional(optionalUpdate),
      act: (bloc) => bloc.add(const FeatureUpdateDismissed()),
      expect: () => [const FeatureUpdateNone()],
    );

    blocTest<FeatureUpdateBloc, FeatureUpdateState>(
      'is ignored when nothing is displayed',
      build: createBloc,
      seed: () => const FeatureUpdateNone(),
      act: (bloc) => bloc.add(const FeatureUpdateDismissed()),
      expect: () => const <FeatureUpdateState>[],
      verify: (_) {
        verifyNever(() => repository.markFeatureUpdateSeen(any()));
      },
    );
  });

  group('FeatureUpdateActionPressed', () {
    blocTest<FeatureUpdateBloc, FeatureUpdateState>(
      'marks the required announcement as seen and emits none',
      build: () {
        when(
          () => repository.markFeatureUpdateSeen('feature-required'),
        ).thenAnswer((_) async => Right(true));
        return createBloc();
      },
      seed: () => const FeatureUpdateRequired(requiredUpdate),
      act: (bloc) => bloc.add(const FeatureUpdateActionPressed()),
      expect: () => [const FeatureUpdateNone()],
      verify: (_) {
        verify(
          () => repository.markFeatureUpdateSeen('feature-required'),
        ).called(1);
      },
    );

    blocTest<FeatureUpdateBloc, FeatureUpdateState>(
      'emits none even when the seen flag cannot be persisted',
      build: () {
        when(
          () => repository.markFeatureUpdateSeen('feature-required'),
        ).thenAnswer((_) async => Left(CacheFailure()));
        return createBloc();
      },
      seed: () => const FeatureUpdateRequired(requiredUpdate),
      act: (bloc) => bloc.add(const FeatureUpdateActionPressed()),
      expect: () => [const FeatureUpdateNone()],
    );
  });
}
