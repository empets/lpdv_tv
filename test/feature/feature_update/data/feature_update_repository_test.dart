import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_error.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/exception.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/feature_update/data/local_service/feature_update_seen_storage.dart';
import 'package:lpdv_tv/feature/feature_update/data/models/feature_update_model.dart';
import 'package:lpdv_tv/feature/feature_update/data/remote_service/feature_update_remote_service.dart';
import 'package:lpdv_tv/feature/feature_update/data/repository/feature_update_repository_impl.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemoteService extends Mock implements FeatureUpdateRemoteService {}

class _MockSeenStorage extends Mock implements FeatureUpdateSeenStorage {}

void main() {
  late _MockRemoteService remoteService;
  late _MockSeenStorage seenStorage;
  late FeatureUpdateRepositoryImpl repository;

  setUp(() {
    remoteService = _MockRemoteService();
    seenStorage = _MockSeenStorage();
    repository = FeatureUpdateRepositoryImpl(remoteService, seenStorage);
  });

  final model = FeatureUpdateModel.fromJson({
    'id': 'feature-1',
    'title': 'Nouveau lecteur',
    'description': 'Une nouvelle expérience de lecture.',
    'isRequired': true,
  });
  final domain = FeatureUpdateModel.toDomain(model);

  void stubRemote(Future<ApiResult<FeatureUpdateModel?>> Function() answer) {
    when(() => remoteService.getCurrent()).thenAnswer((_) => answer());
  }

  test('an unseen announcement is returned', () async {
    stubRemote(() async => Success<FeatureUpdateModel?>(model));
    when(() => seenStorage.isSeen('feature-1')).thenAnswer((_) async => false);

    final result = await repository.checkFeatureUpdate();

    expect(result, Right<Failure, FeatureUpdate?>(domain));
  });

  test('an already seen announcement is filtered out', () async {
    stubRemote(() async => Success<FeatureUpdateModel?>(model));
    when(() => seenStorage.isSeen('feature-1')).thenAnswer((_) async => true);

    final result = await repository.checkFeatureUpdate();

    expect(result, Right<Failure, FeatureUpdate?>(null));
  });

  test('no announcement returns null without reading the storage', () async {
    stubRemote(() async => Success<FeatureUpdateModel?>(null));

    final result = await repository.checkFeatureUpdate();

    expect(result, Right<Failure, FeatureUpdate?>(null));
    verifyNever(() => seenStorage.isSeen(any()));
  });

  test('a network error yields a NetworkFailure', () async {
    when(() => remoteService.getCurrent()).thenThrow(NetWorkException());

    final result = await repository.checkFeatureUpdate();

    expect(
      result,
      Left<Failure, FeatureUpdate?>(
        const NetworkFailure(
          message: 'Pas de connexion internet.',
          code: FailureCode.errorInternetFailed,
        ),
      ),
    );
  });

  test('a server error result yields a ServerFailure', () async {
    stubRemote(
      () async => ServerError<FeatureUpdateModel?>(
        ApiError(code: '500', message: 'ko'),
      ),
    );

    final result = await repository.checkFeatureUpdate();

    expect(result.isLeft(), isTrue);
    expect(
      result.fold((failure) => failure, (_) => null),
      isA<ServerFailure>(),
    );
  });

  test('a storage read failure does not block the user', () async {
    stubRemote(() async => Success<FeatureUpdateModel?>(model));
    when(() => seenStorage.isSeen(any())).thenThrow(Exception('cache ko'));

    final result = await repository.checkFeatureUpdate();

    expect(result, Right<Failure, FeatureUpdate?>(null));
  });

  test('markFeatureUpdateSeen delegates to the storage', () async {
    when(() => seenStorage.markSeen('feature-1')).thenAnswer((_) async {});

    final result = await repository.markFeatureUpdateSeen('feature-1');

    expect(result, Right<Failure, bool>(true));
    verify(() => seenStorage.markSeen('feature-1')).called(1);
  });

  test('markFeatureUpdateSeen fails with a CacheFailure', () async {
    when(() => seenStorage.markSeen('feature-1')).thenThrow(Exception('ko'));

    final result = await repository.markFeatureUpdateSeen('feature-1');

    expect(result.fold((failure) => failure, (_) => null), isA<CacheFailure>());
  });
}
