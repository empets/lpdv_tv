import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_marks.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/verse_ref.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_marks_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/set_bible_mark_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockBibleRepository extends Mock implements BibleRepository {}

VerseRef _ref(String book, int chapter, int verse) =>
    VerseRef(book: book, chapter: chapter, verse: verse);

void main() {
  late _MockBibleRepository repository;

  setUp(() => repository = _MockBibleRepository());

  BibleBookmarksBloc createBloc() => BibleBookmarksBloc(
    getBibleMarksUsecase: GetBibleMarksUsecase(repository),
    setBibleMarkUsecase: SetBibleMarkUsecase(repository),
  );

  blocTest<BibleBookmarksBloc, BibleBookmarksState>(
    'loads marks from the API',
    build: () {
      when(() => repository.getMarks()).thenAnswer(
        (_) async => Right(BibleMarks(bookmarks: [_ref('JHN', 1, 1)])),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const LoadBibleMarksEvent()),
    expect: () => [
      isA<BibleBookmarksState>().having(
        (state) => state.marks,
        'marks',
        isA<LoadState<List<VerseRef>>>(),
      ),
      isA<BibleBookmarksState>().having(
        (state) => state.marks,
        'marks',
        isA<SuccessState<List<VerseRef>>>().having(
          (success) => success.data.single.key,
          'bookmark key',
          'JHN:1:1',
        ),
      ),
    ],
  );

  blocTest<BibleBookmarksBloc, BibleBookmarksState>(
    'reports a load failure',
    build: () {
      when(() => repository.getMarks()).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Réseau')),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const LoadBibleMarksEvent()),
    expect: () => [
      isA<BibleBookmarksState>(),
      isA<BibleBookmarksState>().having(
        (state) => state.marks,
        'marks',
        isA<FailedState<List<VerseRef>>>(),
      ),
    ],
  );

  blocTest<BibleBookmarksBloc, BibleBookmarksState>(
    'toggle marks an unmarked verse with bookmarked true',
    build: () {
      when(
        () => repository.setMark(
          book: 'JHN',
          chapter: 1,
          verse: 2,
          bookmarked: true,
        ),
      ).thenAnswer((_) async => Right(unit));
      return createBloc();
    },
    act: (bloc) => bloc.add(
      const ToggleBibleMarkEvent(book: 'JHN', chapter: 1, verse: 2),
    ),
    expect: () => [
      isA<BibleBookmarksState>().having(
        (state) => state.pendingKeys,
        'pending',
        {'JHN:1:2'},
      ),
      isA<BibleBookmarksState>()
          .having((state) => state.pendingKeys, 'pending cleared', isEmpty)
          .having(
            (state) => state.marks,
            'marks',
            isA<SuccessState<List<VerseRef>>>().having(
              (success) => success.data.single.key,
              'bookmark key',
              'JHN:1:2',
            ),
          ),
    ],
    verify: (_) {
      verify(
        () => repository.setMark(
          book: 'JHN',
          chapter: 1,
          verse: 2,
          bookmarked: true,
        ),
      ).called(1);
    },
  );

  blocTest<BibleBookmarksBloc, BibleBookmarksState>(
    'toggle removes an already marked verse with bookmarked false',
    build: () {
      when(() => repository.getMarks()).thenAnswer(
        (_) async => Right(BibleMarks(bookmarks: [_ref('JHN', 1, 1)])),
      );
      when(
        () => repository.setMark(
          book: 'JHN',
          chapter: 1,
          verse: 1,
          bookmarked: false,
        ),
      ).thenAnswer((_) async => Right(unit));
      return createBloc();
    },
    act: (bloc) async {
      bloc.add(const LoadBibleMarksEvent());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const ToggleBibleMarkEvent(book: 'JHN', chapter: 1, verse: 1));
    },
    skip: 2,
    expect: () => [
      isA<BibleBookmarksState>().having(
        (state) => state.pendingKeys,
        'pending',
        {'JHN:1:1'},
      ),
      isA<BibleBookmarksState>().having(
        (state) => state.marks,
        'marks',
        isA<SuccessState<List<VerseRef>>>().having(
          (success) => success.data,
          'empty marks',
          isEmpty,
        ),
      ),
    ],
    verify: (_) {
      verify(
        () => repository.setMark(
          book: 'JHN',
          chapter: 1,
          verse: 1,
          bookmarked: false,
        ),
      ).called(1);
    },
  );

  blocTest<BibleBookmarksBloc, BibleBookmarksState>(
    'toggle failure leaves marks unchanged and reports the error',
    build: () {
      when(() => repository.getMarks()).thenAnswer(
        (_) async => Right(BibleMarks(bookmarks: [_ref('JHN', 1, 1)])),
      );
      when(
        () => repository.setMark(
          book: 'JHN',
          chapter: 1,
          verse: 1,
          bookmarked: false,
        ),
      ).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Réseau')),
      );
      return createBloc();
    },
    act: (bloc) async {
      bloc.add(const LoadBibleMarksEvent());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const ToggleBibleMarkEvent(book: 'JHN', chapter: 1, verse: 1));
    },
    skip: 2,
    expect: () => [
      isA<BibleBookmarksState>().having(
        (state) => state.pendingKeys,
        'pending',
        {'JHN:1:1'},
      ),
      isA<BibleBookmarksState>()
          .having((state) => state.pendingKeys, 'pending cleared', isEmpty)
          .having((state) => state.actionError, 'error', 'Réseau')
          .having(
            (state) => state.marks,
            'marks unchanged',
            isA<SuccessState<List<VerseRef>>>().having(
              (success) => success.data.single.key,
              'bookmark key',
              'JHN:1:1',
            ),
          ),
    ],
  );
}
