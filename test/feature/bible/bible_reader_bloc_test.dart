import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_chapter.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_books_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_chapters_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_translations_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_verses_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockBibleRepository extends Mock implements BibleRepository {}

BibleTranslation _translation(String code, {bool isDefault = false}) =>
    BibleTranslation(
      id: 'id-$code',
      code: code,
      name: 'Traduction $code',
      language: 'fr',
      isDefault: isDefault,
    );

BibleBook _book(String book, {String? name, String testament = 'NT'}) =>
    BibleBook(
      book: book,
      code: book,
      name: name ?? book,
      testament: testament,
      bookOrder: 1,
      versesCount: 10,
    );

BibleChapter _chapter(int chapter) =>
    BibleChapter(chapter: chapter, versesCount: 5);

BibleVerse _verse(String book, int chapter, int verse) => BibleVerse(
  id: '$book-$chapter-$verse',
  translationCode: 'LSG',
  book: book,
  chapter: chapter,
  verse: verse,
  text: 'Texte $book $chapter:$verse',
);

void main() {
  late _MockBibleRepository repository;

  final lsg = _translation('LSG', isDefault: true);
  final kjv = _translation('KJV');
  const jhn = 'JHN';
  const gen = 'GEN';

  setUp(() => repository = _MockBibleRepository());

  BibleReaderBloc createBloc() => BibleReaderBloc(
    getBibleTranslationsUsecase: GetBibleTranslationsUsecase(repository),
    getBibleBooksUsecase: GetBibleBooksUsecase(repository),
    getBibleChaptersUsecase: GetBibleChaptersUsecase(repository),
    getBibleVersesUsecase: GetBibleVersesUsecase(repository),
  );

  void stubTranslations([List<BibleTranslation>? items]) {
    when(
      () => repository.getTranslations(),
    ).thenAnswer((_) async => Right(items ?? [kjv, lsg]));
  }

  void stubBooks({
    String translation = 'LSG',
    List<BibleBook>? books,
  }) {
    when(
      () => repository.getBooks(translation: translation, lang: 'fr'),
    ).thenAnswer(
      (_) async => Right(books ?? [_book(jhn, name: 'Jean'), _book(gen)]),
    );
  }

  void stubChapters(
    String book, {
    String translation = 'LSG',
    List<BibleChapter>? chapters,
  }) {
    when(
      () => repository.getChapters(book, translation: translation),
    ).thenAnswer((_) async => Right(chapters ?? [for (var i = 1; i <= 3; i++) _chapter(i)]));
  }

  void stubVerses(
    String book,
    int chapter, {
    String translation = 'LSG',
    List<BibleVerse>? verses,
  }) {
    when(
      () => repository.getVerses(book, chapter, translation: translation),
    ).thenAnswer(
      (_) async => Right(verses ?? [_verse(book, chapter, 1)]),
    );
  }

  blocTest<BibleReaderBloc, BibleReaderState>(
    'loads translations, selects the default one and loads books in french',
    build: () {
      stubTranslations();
      stubBooks();
      return createBloc();
    },
    act: (bloc) => bloc.add(const LoadBibleEvent()),
    expect: () => [
      isA<BibleReaderState>().having(
        (state) => state.translations,
        'translations',
        isA<LoadState<List<BibleTranslation>>>(),
      ),
      isA<BibleReaderState>()
          .having(
            (state) => state.selectedTranslation?.code,
            'selected translation',
            'LSG',
          )
          .having(
            (state) => state.translations,
            'translations',
            isA<SuccessState<List<BibleTranslation>>>(),
          ),
      isA<BibleReaderState>().having(
        (state) => state.books,
        'books',
        isA<LoadState<List<BibleBook>>>(),
      ),
      isA<BibleReaderState>()
          .having(
            (state) => state.books,
            'books',
            isA<SuccessState<List<BibleBook>>>(),
          )
          .having(
            (state) =>
                (state.books as SuccessState<List<BibleBook>>).data.length,
            'books count',
            2,
          ),
    ],
    verify: (_) {
      verify(() => repository.getTranslations()).called(1);
      verify(
        () => repository.getBooks(translation: 'LSG', lang: 'fr'),
      ).called(1);
    },
  );

  blocTest<BibleReaderBloc, BibleReaderState>(
    'uses the requested translation when provided',
    build: () {
      stubTranslations();
      stubBooks(translation: 'KJV');
      return createBloc();
    },
    act: (bloc) => bloc.add(const LoadBibleEvent(translation: 'KJV')),
    expect: () => [
      isA<BibleReaderState>(),
      isA<BibleReaderState>().having(
        (state) => state.selectedTranslation?.code,
        'selected translation',
        'KJV',
      ),
      isA<BibleReaderState>(),
      isA<BibleReaderState>().having(
        (state) => state.books,
        'books',
        isA<SuccessState<List<BibleBook>>>(),
      ),
    ],
    verify: (_) {
      verify(
        () => repository.getBooks(translation: 'KJV', lang: 'fr'),
      ).called(1);
    },
  );

  blocTest<BibleReaderBloc, BibleReaderState>(
    'reports a translations failure without loading books',
    build: () {
      when(
        () => repository.getTranslations(),
      ).thenAnswer((_) async => const Left(NetworkFailure(message: 'Réseau')));
      return createBloc();
    },
    act: (bloc) => bloc.add(const LoadBibleEvent()),
    expect: () => [
      isA<BibleReaderState>(),
      isA<BibleReaderState>().having(
        (state) => state.translations,
        'translations',
        isA<FailedState<List<BibleTranslation>>>().having(
          (failed) => failed.message,
          'message',
          'Réseau',
        ),
      ),
    ],
    verify: (_) {
      verifyNever(
        () => repository.getBooks(
          translation: any(named: 'translation'),
          lang: any(named: 'lang'),
        ),
      );
    },
  );

  blocTest<BibleReaderBloc, BibleReaderState>(
    'empty translations list is reported as a failure',
    build: () {
      stubTranslations([]);
      return createBloc();
    },
    act: (bloc) => bloc.add(const LoadBibleEvent()),
    expect: () => [
      isA<BibleReaderState>(),
      isA<BibleReaderState>().having(
        (state) => state.translations,
        'translations',
        isA<FailedState<List<BibleTranslation>>>(),
      ),
    ],
  );

  blocTest<BibleReaderBloc, BibleReaderState>(
    'reports a books failure',
    build: () {
      stubTranslations();
      when(
        () => repository.getBooks(translation: 'LSG', lang: 'fr'),
      ).thenAnswer((_) async => const Left(NetworkFailure(message: 'Erreur')));
      return createBloc();
    },
    act: (bloc) => bloc.add(const LoadBibleEvent()),
    expect: () => [
      isA<BibleReaderState>(),
      isA<BibleReaderState>(),
      isA<BibleReaderState>(),
      isA<BibleReaderState>().having(
        (state) => state.books,
        'books',
        isA<FailedState<List<BibleBook>>>(),
      ),
    ],
  );

  blocTest<BibleReaderBloc, BibleReaderState>(
    'selecting a book loads its chapters with the active translation',
    build: () {
      stubTranslations();
      stubBooks();
      stubChapters(jhn);
      return createBloc();
    },
    act: (bloc) async {
      bloc.add(const LoadBibleEvent());
      await Future<void>.delayed(Duration.zero);
      bloc.add(SelectBookEvent(_book(jhn, name: 'Jean')));
    },
    expect: () => [
      isA<BibleReaderState>(),
      isA<BibleReaderState>(),
      isA<BibleReaderState>(),
      isA<BibleReaderState>(),
      isA<BibleReaderState>().having(
        (state) => state.selectedBook?.book,
        'selected book',
        jhn,
      ),
      isA<BibleReaderState>().having(
        (state) => state.chapters,
        'chapters',
        isA<SuccessState<List<BibleChapter>>>().having(
          (success) => success.data.length,
          'chapters count',
          3,
        ),
      ),
    ],
    verify: (_) {
      verify(() => repository.getChapters(jhn, translation: 'LSG')).called(1);
    },
  );

  blocTest<BibleReaderBloc, BibleReaderState>(
    'selecting a chapter loads verses and can move to next/previous chapter',
    build: () {
      stubTranslations();
      stubBooks();
      stubChapters(jhn);
      stubVerses(jhn, 1);
      stubVerses(jhn, 2);
      return createBloc();
    },
    act: (bloc) async {
      bloc.add(const LoadBibleEvent());
      await Future<void>.delayed(Duration.zero);
      bloc.add(SelectBookEvent(_book(jhn, name: 'Jean')));
      await Future<void>.delayed(Duration.zero);
      bloc.add(SelectChapterEvent(_chapter(1)));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const GoToNextChapterEvent());
    },
    skip: 4,
    expect: () => [
      isA<BibleReaderState>().having(
        (state) => state.selectedBook?.book,
        'selected book',
        jhn,
      ),
      isA<BibleReaderState>().having(
        (state) => state.chapters,
        'chapters',
        isA<SuccessState<List<BibleChapter>>>(),
      ),
      isA<BibleReaderState>().having(
        (state) => state.selectedChapter?.chapter,
        'selected chapter',
        1,
      ),
      isA<BibleReaderState>().having(
        (state) => state.verses,
        'verses',
        isA<SuccessState<List<BibleVerse>>>(),
      ),
      isA<BibleReaderState>().having(
        (state) => state.selectedChapter?.chapter,
        'next chapter',
        2,
      ),
      isA<BibleReaderState>().having(
        (state) => state.verses,
        'next verses',
        isA<SuccessState<List<BibleVerse>>>().having(
          (success) => success.data.single.chapter,
          'chapter of verse',
          2,
        ),
      ),
    ],
    verify: (_) {
      verify(() => repository.getVerses(jhn, 1, translation: 'LSG')).called(1);
      verify(() => repository.getVerses(jhn, 2, translation: 'LSG')).called(1);
    },
  );

  blocTest<BibleReaderBloc, BibleReaderState>(
    'stopping at the first chapter ignores previous navigation',
    build: () {
      stubTranslations();
      stubBooks();
      stubChapters(jhn);
      stubVerses(jhn, 1);
      return createBloc();
    },
    act: (bloc) async {
      bloc.add(const LoadBibleEvent());
      await Future<void>.delayed(Duration.zero);
      bloc.add(SelectBookEvent(_book(jhn, name: 'Jean')));
      await Future<void>.delayed(Duration.zero);
      bloc.add(SelectChapterEvent(_chapter(1)));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const GoToPreviousChapterEvent());
    },
    skip: 4,
    expect: () => [
      isA<BibleReaderState>(),
      isA<BibleReaderState>(),
      isA<BibleReaderState>(),
      isA<BibleReaderState>(),
    ],
    verify: (_) {
      verify(
        () => repository.getVerses(
          jhn,
          any(),
          translation: any(named: 'translation'),
        ),
      ).called(1);
    },
  );

  blocTest<BibleReaderBloc, BibleReaderState>(
    'deep link loads chapters and verses for the requested book and chapter',
    build: () {
      stubTranslations();
      stubBooks();
      stubChapters(jhn);
      stubVerses(jhn, 2);
      return createBloc();
    },
    act: (bloc) => bloc.add(
      const LoadBibleEvent(
        initialBook: jhn,
        initialChapter: 2,
        translation: 'LSG',
      ),
    ),
    expect: () => [
      isA<BibleReaderState>(),
      isA<BibleReaderState>(),
      isA<BibleReaderState>(),
      isA<BibleReaderState>().having(
        (state) => state.books,
        'books',
        isA<SuccessState<List<BibleBook>>>(),
      ),
      isA<BibleReaderState>().having(
        (state) => state.selectedBook?.book,
        'selected book',
        jhn,
      ),
      isA<BibleReaderState>().having(
        (state) => state.chapters,
        'chapters',
        isA<SuccessState<List<BibleChapter>>>(),
      ),
      isA<BibleReaderState>().having(
        (state) => state.selectedChapter?.chapter,
        'selected chapter',
        2,
      ),
      isA<BibleReaderState>().having(
        (state) => state.verses,
        'verses',
        isA<SuccessState<List<BibleVerse>>>(),
      ),
    ],
    verify: (_) {
      verify(() => repository.getChapters(jhn, translation: 'LSG')).called(1);
      verify(() => repository.getVerses(jhn, 2, translation: 'LSG')).called(1);
    },
  );

  blocTest<BibleReaderBloc, BibleReaderState>(
    'changing translation reloads books, chapters and verses with the new code',
    build: () {
      stubTranslations();
      stubBooks();
      stubChapters(jhn);
      stubVerses(jhn, 1);
      stubBooks(translation: 'KJV');
      stubChapters(jhn, translation: 'KJV');
      stubVerses(jhn, 1, translation: 'KJV');
      return createBloc();
    },
    act: (bloc) async {
      bloc.add(const LoadBibleEvent());
      await Future<void>.delayed(Duration.zero);
      bloc.add(SelectBookEvent(_book(jhn)));
      await Future<void>.delayed(Duration.zero);
      bloc.add(SelectChapterEvent(_chapter(1)));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const SelectTranslationEvent('KJV'));
    },
    skip: 8,
    expect: () => [
      isA<BibleReaderState>().having(
        (state) => state.selectedTranslation?.code,
        'new translation',
        'KJV',
      ),
      isA<BibleReaderState>().having(
        (state) => state.books,
        'books reloaded',
        isA<SuccessState<List<BibleBook>>>(),
      ),
      isA<BibleReaderState>().having(
        (state) => state.chapters,
        'chapters reloading',
        isA<LoadState<List<BibleChapter>>>(),
      ),
      isA<BibleReaderState>().having(
        (state) => state.chapters,
        'chapters reloaded',
        isA<SuccessState<List<BibleChapter>>>(),
      ),
      isA<BibleReaderState>().having(
        (state) => state.verses,
        'verses reloading',
        isA<LoadState<List<BibleVerse>>>(),
      ),
      isA<BibleReaderState>().having(
        (state) => state.verses,
        'verses in new translation',
        isA<SuccessState<List<BibleVerse>>>(),
      ),
    ],
    verify: (_) {
      verify(
        () => repository.getBooks(translation: 'KJV', lang: 'fr'),
      ).called(1);
      verify(() => repository.getChapters(jhn, translation: 'KJV')).called(1);
      verify(() => repository.getVerses(jhn, 1, translation: 'KJV')).called(1);
    },
  );

  blocTest<BibleReaderBloc, BibleReaderState>(
    'retry reloads chapters after a chapters failure',
    build: () {
      var attempt = 0;
      stubTranslations();
      stubBooks();
      when(
        () => repository.getChapters(jhn, translation: 'LSG'),
      ).thenAnswer((_) async {
        attempt++;
        if (attempt == 1) {
          return const Left(NetworkFailure(message: 'Erreur'));
        }
        return Right([_chapter(1)]);
      });
      return createBloc();
    },
    act: (bloc) async {
      bloc.add(const LoadBibleEvent());
      await Future<void>.delayed(Duration.zero);
      bloc.add(SelectBookEvent(_book(jhn, name: 'Jean')));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const RetryBibleReaderEvent());
    },
    skip: 4,
    expect: () => [
      isA<BibleReaderState>()
          .having(
            (state) => state.selectedBook?.book,
            'selected book',
            jhn,
          )
          .having(
            (state) => state.chapters,
            'chapters loader',
            isA<LoadState<List<BibleChapter>>>(),
          ),
      isA<BibleReaderState>().having(
        (state) => state.chapters,
        'chapters failure',
        isA<FailedState<List<BibleChapter>>>(),
      ),
      isA<BibleReaderState>().having(
        (state) => state.chapters,
        'chapters loader on retry',
        isA<LoadState<List<BibleChapter>>>(),
      ),
      isA<BibleReaderState>().having(
        (state) => state.chapters,
        'chapters success',
        isA<SuccessState<List<BibleChapter>>>(),
      ),
    ],
  );
}
