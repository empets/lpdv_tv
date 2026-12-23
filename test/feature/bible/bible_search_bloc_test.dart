import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_search_page.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/search_bible_verses_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_search_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_search_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_search_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockBibleRepository extends Mock implements BibleRepository {}

BibleVerse _verse(int verse, {String book = 'JHN'}) => BibleVerse(
  id: '$book-1-$verse',
  translationCode: 'LSG',
  book: book,
  chapter: 1,
  verse: verse,
  text: 'Texte $verse',
);

void main() {
  late _MockBibleRepository repository;

  setUp(() => repository = _MockBibleRepository());

  BibleSearchBloc createBloc() =>
      BibleSearchBloc(searchBibleVersesUsecase: SearchBibleVersesUsecase(repository));

  void stubPage({
    required String query,
    required int page,
    required List<BibleVerse> verses,
    required int total,
    String translation = 'LSG',
  }) {
    when(
      () => repository.searchVerses(
        query: query,
        translation: translation,
        page: page,
        lang: 'fr',
      ),
    ).thenAnswer((_) async => Right(BibleSearchPage(verses: verses, total: total)));
  }

  blocTest<BibleSearchBloc, BibleSearchState>(
    'submits a search on page 1 with the active translation',
    build: () {
      stubPage(
        query: 'parole',
        page: 1,
        verses: [_verse(1), _verse(2)],
        total: 10,
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(
      const SubmitBibleSearchEvent(' parole ', translation: 'LSG'),
    ),
    expect: () => [
      isA<BibleSearchState>()
          .having((state) => state.query, 'query', 'parole')
          .having(
            (state) => state.results,
            'loading',
            isA<LoadState<List<BibleVerse>>>(),
          ),
      isA<BibleSearchState>()
          .having((state) => state.page, 'page', 1)
          .having((state) => state.total, 'total', 10)
          .having(
            (state) => state.results,
            'results',
            isA<SuccessState<List<BibleVerse>>>().having(
              (success) => success.data.length,
              'count',
              2,
            ),
          ),
    ],
  );

  blocTest<BibleSearchBloc, BibleSearchState>(
    'an empty query clears results without calling the API',
    build: createBloc,
    act: (bloc) => bloc.add(const SubmitBibleSearchEvent('   ')),
    expect: () => [
      isA<BibleSearchState>()
          .having((state) => state.query, 'query', '')
          .having(
            (state) => state.results,
            'results',
            isA<InitialState<List<BibleVerse>>>(),
          ),
    ],
    verify: (_) {
      verifyNever(
        () => repository.searchVerses(
          query: any(named: 'query'),
          translation: any(named: 'translation'),
          page: any(named: 'page'),
          lang: any(named: 'lang'),
        ),
      );
    },
  );

  blocTest<BibleSearchBloc, BibleSearchState>(
    'load more appends the next page until the total is reached',
    build: () {
      stubPage(
        query: 'parole',
        page: 1,
        verses: [_verse(1), _verse(2)],
        total: 3,
      );
      stubPage(query: 'parole', page: 2, verses: [_verse(3)], total: 3);
      return createBloc();
    },
    act: (bloc) async {
      bloc.add(const SubmitBibleSearchEvent('parole', translation: 'LSG'));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const LoadMoreBibleSearchEvent());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const LoadMoreBibleSearchEvent());
    },
    expect: () => [
      isA<BibleSearchState>().having(
        (state) => state.results,
        'loading',
        isA<LoadState<List<BibleVerse>>>(),
      ),
      isA<BibleSearchState>().having((state) => state.total, 'total', 3),
      isA<BibleSearchState>().having(
        (state) => state.isLoadingMore,
        'isLoadingMore',
        isTrue,
      ),
      isA<BibleSearchState>()
          .having((state) => state.page, 'page', 2)
          .having((state) => state.isLoadingMore, 'isLoadingMore', isFalse)
          .having(
            (state) => state.results,
            'merged results',
            isA<SuccessState<List<BibleVerse>>>().having(
              (success) => success.data.map((verse) => verse.verse).toList(),
              'verses',
              [1, 2, 3],
            ),
          ),
    ],
    verify: (_) {
      verify(
        () => repository.searchVerses(
          query: 'parole',
          translation: 'LSG',
          page: 2,
          lang: 'fr',
        ),
      ).called(1);
    },
  );

  blocTest<BibleSearchBloc, BibleSearchState>(
    'load more failure keeps existing results and reports the error',
    build: () {
      stubPage(
        query: 'parole',
        page: 1,
        verses: [_verse(1)],
        total: 5,
      );
      when(
        () => repository.searchVerses(
          query: 'parole',
          translation: 'LSG',
          page: 2,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Réseau')),
      );
      return createBloc();
    },
    act: (bloc) async {
      bloc.add(const SubmitBibleSearchEvent('parole', translation: 'LSG'));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const LoadMoreBibleSearchEvent());
    },
    skip: 2,
    expect: () => [
      isA<BibleSearchState>().having(
        (state) => state.isLoadingMore,
        'isLoadingMore',
        isTrue,
      ),
      isA<BibleSearchState>()
          .having((state) => state.isLoadingMore, 'isLoadingMore', isFalse)
          .having((state) => state.loadMoreError, 'error', 'Réseau')
          .having(
            (state) => state.results,
            'kept results',
            isA<SuccessState<List<BibleVerse>>>().having(
              (success) => success.data.length,
              'count',
              1,
            ),
          ),
    ],
  );

  blocTest<BibleSearchBloc, BibleSearchState>(
    'search failure reports the error and retry re-runs the query',
    build: () {
      var attempt = 0;
      when(
        () => repository.searchVerses(
          query: 'parole',
          translation: 'LSG',
          page: 1,
          lang: 'fr',
        ),
      ).thenAnswer((_) async {
        attempt++;
        if (attempt == 1) {
          return const Left(NetworkFailure(message: 'Réseau'));
        }
        return Right(BibleSearchPage(verses: [_verse(1)], total: 1));
      });
      return createBloc();
    },
    act: (bloc) async {
      bloc.add(const SubmitBibleSearchEvent('parole', translation: 'LSG'));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const RetryBibleSearchEvent());
    },
    expect: () => [
      isA<BibleSearchState>().having(
        (state) => state.results,
        'loading',
        isA<LoadState<List<BibleVerse>>>(),
      ),
      isA<BibleSearchState>().having(
        (state) => state.results,
        'failed',
        isA<FailedState<List<BibleVerse>>>(),
      ),
      isA<BibleSearchState>().having(
        (state) => state.results,
        'loading on retry',
        isA<LoadState<List<BibleVerse>>>(),
      ),
      isA<BibleSearchState>().having(
        (state) => state.results,
        'success',
        isA<SuccessState<List<BibleVerse>>>(),
      ),
    ],
  );
}
