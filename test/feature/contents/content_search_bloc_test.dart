import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/search_result.dart';
import 'package:lpdv_tv/feature/contents/domaine/repository/contents_repository.dart';
import 'package:lpdv_tv/feature/contents/domaine/usecase/search_contents_usecase.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/content_search_bloc.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/content_search_event.dart';
import 'package:mocktail/mocktail.dart';

class _MockContentsRepository extends Mock implements ContentsRepository {}

SearchResult _result({
  List<SearchHit>? data,
  int total = 1,
  int page = 1,
  int perPage = 12,
  String query = 'grace',
}) => SearchResult(
  data: data ?? [_hit()],
  meta: SearchMeta(
    total: total,
    page: page,
    perPage: perPage,
    query: query,
  ),
);

SearchHit _hit({String id = 'hit-1', String title = 'La grâce'}) =>
    SearchHit(id: id, title: title, type: 'article');

void main() {
  late _MockContentsRepository repository;

  setUp(() => repository = _MockContentsRepository());

  ContentSearchBloc createBloc() =>
      ContentSearchBloc(searchContentsUsecase: SearchContentsUsecase(repository));

  blocTest<ContentSearchBloc, ApiState<SearchResult>>(
    'does not call the API for an empty query',
    build: () => createBloc(),
    act: (bloc) => bloc.add(const SearchContentsEvent(query: '   ')),
    expect: () => [isA<InitialState<SearchResult>>()],
    verify: (_) => verifyNever(
      () => repository.search(
        query: '   ',
        type: null,
        page: 1,
        perPage: 12,
        lang: 'fr',
      ),
    ),
  );

  blocTest<ContentSearchBloc, ApiState<SearchResult>>(
    'searches and exposes the search hits',
    build: () {
      when(
        () => repository.search(
          query: 'grace',
          type: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer((_) async => Right(_result()));
      return createBloc();
    },
    act: (bloc) => bloc.add(const SearchContentsEvent(query: ' grace ')),
    expect: () => [
      isA<LoadState<SearchResult>>(),
      isA<SuccessState<SearchResult>>()
          .having((s) => s.data.data.single.title, 'title', 'La grâce')
          .having((s) => s.data.meta.query, 'query', 'grace'),
    ],
  );

  blocTest<ContentSearchBloc, ApiState<SearchResult>>(
    'returns an empty result when nothing matches',
    build: () {
      when(
        () => repository.search(
          query: 'inconnu',
          type: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right(
          _result(data: <SearchHit>[], total: 0, query: 'inconnu'),
        ),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const SearchContentsEvent(query: 'inconnu')),
    expect: () => [
      isA<LoadState<SearchResult>>(),
      isA<SuccessState<SearchResult>>().having(
        (s) => s.data.data,
        'data',
        isEmpty,
      ),
    ],
  );

  blocTest<ContentSearchBloc, ApiState<SearchResult>>(
    'change type filters results and resets to page 1',
    build: () {
      when(
        () => repository.search(
          query: 'grace',
          type: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer((_) async => Right(_result()));
      when(
        () => repository.search(
          query: 'grace',
          type: 'video',
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right(
          _result(data: [_hit(title: 'Vidéo grâce')]),
        ),
      );
      return createBloc();
    },
    act: (bloc) {
      bloc.add(const SearchContentsEvent(query: 'grace'));
      bloc.add(const ChangeSearchTypeEvent('video'));
    },
    expect: () => [
      isA<LoadState<SearchResult>>(),
      isA<SuccessState<SearchResult>>(),
      isA<LoadState<SearchResult>>(),
      isA<SuccessState<SearchResult>>().having(
        (s) => s.data.data.single.title,
        'title',
        'Vidéo grâce',
      ),
    ],
    verify: (bloc) {
      expect(bloc.currentType, 'video');
      expect(bloc.currentPage, 1);
      verify(
        () => repository.search(
          query: 'grace',
          type: 'video',
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).called(1);
    },
  );

  blocTest<ContentSearchBloc, ApiState<SearchResult>>(
    'change page loads the next page within bounds',
    build: () {
      when(
        () => repository.search(
          query: 'grace',
          type: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right(_result(total: 30, page: 1)),
      );
      when(
        () => repository.search(
          query: 'grace',
          type: null,
          page: 2,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right(
          _result(
            total: 30,
            page: 2,
            data: [_hit(id: 'hit-2', title: 'Deuxième page')],
          ),
        ),
      );
      return createBloc();
    },
    act: (bloc) {
      bloc.add(const SearchContentsEvent(query: 'grace'));
      bloc.add(const ChangeSearchPageEvent(2));
    },
    expect: () => [
      isA<LoadState<SearchResult>>(),
      isA<SuccessState<SearchResult>>(),
      isA<LoadState<SearchResult>>(),
      isA<SuccessState<SearchResult>>()
          .having((s) => s.data.meta.page, 'page', 2)
          .having((s) => s.data.data.single.title, 'title', 'Deuxième page'),
    ],
  );

  blocTest<ContentSearchBloc, ApiState<SearchResult>>(
    'report HTTP 400 and 429 failures as failed state messages',
    build: () {
      when(
        () => repository.search(
          query: 'grace',
          type: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => const Left(
          ServerFailure(message: 'Trop de requêtes', code: '429'),
        ),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const SearchContentsEvent(query: 'grace')),
    expect: () => [
      isA<LoadState<SearchResult>>(),
      isA<FailedState<SearchResult>>().having(
        (s) => s.message,
        'message',
        'Trop de requêtes',
      ),
    ],
  );

  blocTest<ContentSearchBloc, ApiState<SearchResult>>(
    'ignores out-of-bounds pages without calling the API',
    build: () => createBloc(),
    seed: () => ApiState.success(_result(total: 30, page: 1)),
    act: (bloc) => bloc.add(const ChangeSearchPageEvent(4)),
    expect: () => <ApiState<SearchResult>>[],
    verify: (_) => verifyNever(
      () => repository.search(
        query: '',
        type: null,
        page: 4,
        perPage: 12,
        lang: 'fr',
      ),
    ),
  );
}
