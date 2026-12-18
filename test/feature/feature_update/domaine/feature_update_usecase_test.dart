import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/repository/feature_update_repository.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/usecase/check_feature_update_usecase.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/usecase/mark_feature_update_seen_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockFeatureUpdateRepository extends Mock
    implements FeatureUpdateRepository {}

void main() {
  late _MockFeatureUpdateRepository repository;

  setUp(() => repository = _MockFeatureUpdateRepository());

  const update = FeatureUpdate(
    id: 'feature-1',
    title: 'Nouveau lecteur',
    description: 'Une nouvelle expérience de lecture.',
    isRequired: false,
  );

  group('CheckFeatureUpdateUseCase', () {
    test('delegates to the repository and returns the announcement', () async {
      when(
        () => repository.checkFeatureUpdate(),
      ).thenAnswer((_) async => Right<Failure, FeatureUpdate?>(update));

      final result = await CheckFeatureUpdateUseCase(
        repository,
      ).call(EmptyRequest());

      expect(result, Right<Failure, FeatureUpdate?>(update));
      verify(() => repository.checkFeatureUpdate()).called(1);
    });

    test('returns null when there is no announcement', () async {
      when(
        () => repository.checkFeatureUpdate(),
      ).thenAnswer((_) async => Right<Failure, FeatureUpdate?>(null));

      final result = await CheckFeatureUpdateUseCase(
        repository,
      ).call(EmptyRequest());

      expect(result, Right<Failure, FeatureUpdate?>(null));
    });

    test('propagates the failure', () async {
      const failure = NetworkFailure(message: 'Pas de connexion internet.');
      when(
        () => repository.checkFeatureUpdate(),
      ).thenAnswer((_) async => Left<Failure, FeatureUpdate?>(failure));

      final result = await CheckFeatureUpdateUseCase(
        repository,
      ).call(EmptyRequest());

      expect(result, Left<Failure, FeatureUpdate?>(failure));
    });
  });

  group('MarkFeatureUpdateSeenUsecase', () {
    test('delegates to the repository with the announcement id', () async {
      when(
        () => repository.markFeatureUpdateSeen('feature-1'),
      ).thenAnswer((_) async => Right<Failure, bool>(true));

      final result = await MarkFeatureUpdateSeenUsecase(repository)(
        'feature-1',
      );

      expect(result, Right<Failure, bool>(true));
      verify(() => repository.markFeatureUpdateSeen('feature-1')).called(1);
    });

    test('propagates the failure', () async {
      const failure = CacheFailure();
      when(
        () => repository.markFeatureUpdateSeen('feature-1'),
      ).thenAnswer((_) async => Left<Failure, bool>(failure));

      final result = await MarkFeatureUpdateSeenUsecase(repository)(
        'feature-1',
      );

      expect(result, Left<Failure, bool>(failure));
    });
  });
}
