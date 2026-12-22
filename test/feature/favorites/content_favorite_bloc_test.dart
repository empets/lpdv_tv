import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/favorites/domaine/entities/content_collections.dart';
import 'package:lpdv_tv/feature/favorites/domaine/repository/favorites_repository.dart';
import 'package:lpdv_tv/feature/favorites/domaine/usecase/content_favorite_usecases.dart';
import 'package:lpdv_tv/feature/favorites/presentation/bloc/content_favorite_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockFavoritesRepository extends Mock implements FavoritesRepository {}

ContentCollections _collections({bool favorite = false}) => ContentCollections(
  favorite: favorite,
  watchLater: false,
  playlistIds: const [],
);

void main() {
  late _MockFavoritesRepository repository;

  setUp(() => repository = _MockFavoritesRepository());

  ContentFavoriteBloc createBloc() => ContentFavoriteBloc(
    getContentCollections: GetContentCollectionsUsecase(repository),
    addFavorite: AddFavoriteUsecase(repository),
    removeFavorite: RemoveFavoriteUsecase(repository),
  );

  blocTest<ContentFavoriteBloc, ContentFavoriteState>(
    'loads favorite true state',
    build: () {
      when(
        () => repository.getContentCollections('c1'),
      ).thenAnswer((_) async => Right(_collections(favorite: true)));
      return createBloc();
    },
    act: (bloc) => bloc.add(const LoadContentFavoriteEvent('c1')),
    expect: () => [
      const ContentFavoriteState(isLoading: true),
      const ContentFavoriteState(isLoading: false, isFavorite: true),
    ],
  );

  blocTest<ContentFavoriteBloc, ContentFavoriteState>(
    'loads favorite false state',
    build: () {
      when(
        () => repository.getContentCollections('c1'),
      ).thenAnswer((_) async => Right(_collections(favorite: false)));
      return createBloc();
    },
    act: (bloc) => bloc.add(const LoadContentFavoriteEvent('c1')),
    expect: () => [
      const ContentFavoriteState(isLoading: true),
      const ContentFavoriteState(isLoading: false, isFavorite: false),
    ],
  );

  blocTest<ContentFavoriteBloc, ContentFavoriteState>(
    'failed load keeps the button inactive and exposes an error',
    build: () {
      when(
        () => repository.getContentCollections('c1'),
      ).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Réseau indisponible')),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const LoadContentFavoriteEvent('c1')),
    expect: () => [
      const ContentFavoriteState(isLoading: true),
      const ContentFavoriteState(
        isLoading: false,
        isFavorite: false,
        error: 'Réseau indisponible',
      ),
    ],
  );

  blocTest<ContentFavoriteBloc, ContentFavoriteState>(
    'adding a favorite calls POST and turns the button active',
    build: () {
      when(
        () => repository.addFavorite('c1'),
      ).thenAnswer((_) async => Right(FavoriteToggle(on: true)));
      return createBloc();
    },
    seed: () => const ContentFavoriteState(isFavorite: false),
    act: (bloc) => bloc.add(const ToggleContentFavoriteEvent('c1')),
    expect: () => [
      const ContentFavoriteState(isFavorite: false, isUpdating: true),
      const ContentFavoriteState(isFavorite: true, isUpdating: false),
    ],
    verify: (_) {
      verify(() => repository.addFavorite('c1')).called(1);
      verifyNever(() => repository.removeFavorite(any()));
    },
  );

  blocTest<ContentFavoriteBloc, ContentFavoriteState>(
    'removing a favorite calls DELETE and turns the button inactive',
    build: () {
      when(
        () => repository.removeFavorite('c1'),
      ).thenAnswer((_) async => Right(FavoriteToggle(on: false)));
      return createBloc();
    },
    seed: () => const ContentFavoriteState(isFavorite: true),
    act: (bloc) => bloc.add(const ToggleContentFavoriteEvent('c1')),
    expect: () => [
      const ContentFavoriteState(isFavorite: true, isUpdating: true),
      const ContentFavoriteState(isFavorite: false, isUpdating: false),
    ],
    verify: (_) {
      verify(() => repository.removeFavorite('c1')).called(1);
      verifyNever(() => repository.addFavorite(any()));
    },
  );

  blocTest<ContentFavoriteBloc, ContentFavoriteState>(
    'failed add keeps the button inactive and exposes an error',
    build: () {
      when(
        () => repository.addFavorite('c1'),
      ).thenAnswer(
        (_) async => const Left(ServerFailure(message: 'Requête invalide')),
      );
      return createBloc();
    },
    seed: () => const ContentFavoriteState(isFavorite: false),
    act: (bloc) => bloc.add(const ToggleContentFavoriteEvent('c1')),
    expect: () => [
      const ContentFavoriteState(isFavorite: false, isUpdating: true),
      const ContentFavoriteState(
        isFavorite: false,
        isUpdating: false,
        error: 'Requête invalide',
      ),
    ],
  );

  blocTest<ContentFavoriteBloc, ContentFavoriteState>(
    'failed remove keeps the button active and exposes an error',
    build: () {
      when(
        () => repository.removeFavorite('c1'),
      ).thenAnswer(
        (_) async => const Left(ServerFailure(message: 'Trop de requêtes')),
      );
      return createBloc();
    },
    seed: () => const ContentFavoriteState(isFavorite: true),
    act: (bloc) => bloc.add(const ToggleContentFavoriteEvent('c1')),
    expect: () => [
      const ContentFavoriteState(isFavorite: true, isUpdating: true),
      const ContentFavoriteState(
        isFavorite: true,
        isUpdating: false,
        error: 'Trop de requêtes',
      ),
    ],
  );

  blocTest<ContentFavoriteBloc, ContentFavoriteState>(
    'ignores toggle while an update is already in progress',
    build: () => createBloc(),
    seed: () => const ContentFavoriteState(isFavorite: false, isUpdating: true),
    act: (bloc) => bloc.add(const ToggleContentFavoriteEvent('c1')),
    expect: () => <ContentFavoriteState>[],
    verify: (_) => verifyNever(() => repository.addFavorite(any())),
  );

  blocTest<ContentFavoriteBloc, ContentFavoriteState>(
    'ignores toggle while the initial load is in progress',
    build: () => createBloc(),
    seed: () => const ContentFavoriteState(isLoading: true),
    act: (bloc) => bloc.add(const ToggleContentFavoriteEvent('c1')),
    expect: () => <ContentFavoriteState>[],
    verify: (_) => verifyNever(() => repository.addFavorite(any())),
  );

  test('ignores a stale load response after switching content', () async {
    final c1Completer = Completer<Either<Failure, ContentCollections>>();
    when(
      () => repository.getContentCollections('c1'),
    ).thenAnswer((_) => c1Completer.future);
    when(
      () => repository.getContentCollections('c2'),
    ).thenAnswer((_) async => Right(_collections(favorite: false)));
    final bloc = createBloc();
    addTearDown(bloc.close);
    final states = <ContentFavoriteState>[];
    final subscription = bloc.stream.listen(states.add);
    addTearDown(subscription.cancel);

    bloc.add(const LoadContentFavoriteEvent('c1'));
    await Future<void>.delayed(Duration.zero);
    bloc.add(const LoadContentFavoriteEvent('c2'));
    await Future<void>.delayed(Duration.zero);
    c1Completer.complete(Right(_collections(favorite: true)));
    await Future<void>.delayed(Duration.zero);

    expect(states.map((state) => state.isLoading).toList(), [true, false]);
    expect(bloc.state.isFavorite, isFalse);
    expect(bloc.state.isLoading, isFalse);
    expect(bloc.state.error, isNull);
  });
}
