import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_marks.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_search_page.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_books_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_chapters_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_marks_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_translations_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_verses_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/search_bible_verses_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/set_bible_mark_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_search_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_reader_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_search_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockBibleRepository extends Mock implements BibleRepository {}

BibleVerse _verse(int verse, {String book = 'JHN', int chapter = 1}) =>
    BibleVerse(
      id: '$book-$chapter-$verse',
      translationCode: 'LSG',
      book: book,
      chapter: chapter,
      verse: verse,
      text: 'Texte $verse',
    );

void main() {
  late _MockBibleRepository repository;

  setUp(() async {
    await getIt.reset();
    repository = _MockBibleRepository();
    getIt.registerFactory<BibleSearchBloc>(
      () => BibleSearchBloc(
        searchBibleVersesUsecase: SearchBibleVersesUsecase(repository),
      ),
    );
    getIt.registerFactory<BibleReaderBloc>(
      () => BibleReaderBloc(
        getBibleTranslationsUsecase: GetBibleTranslationsUsecase(repository),
        getBibleBooksUsecase: GetBibleBooksUsecase(repository),
        getBibleChaptersUsecase: GetBibleChaptersUsecase(repository),
        getBibleVersesUsecase: GetBibleVersesUsecase(repository),
      ),
    );
    getIt.registerFactory<BibleBookmarksBloc>(
      () => BibleBookmarksBloc(
        getBibleMarksUsecase: GetBibleMarksUsecase(repository),
        setBibleMarkUsecase: SetBibleMarkUsecase(repository),
      ),
    );
  });

  tearDown(() async => getIt.reset());

  void stubReaderReady() {
    when(() => repository.getTranslations()).thenAnswer(
      (_) async => Right([
        BibleTranslation(
          id: 't1',
          code: 'LSG',
          name: 'Louis Segond',
          language: 'fr',
          isDefault: true,
        ),
      ]),
    );
    when(
      () => repository.getBooks(translation: 'LSG', lang: 'fr'),
    ).thenAnswer(
      (_) async => Right([
        BibleBook(book: 'JHN', code: 'JHN', name: 'Jean', testament: 'NT'),
      ]),
    );
    when(() => repository.getChapters('JHN', translation: 'LSG')).thenAnswer(
      (_) async => Right(const []),
    );
    when(
      () => repository.getVerses('JHN', 1, translation: 'LSG'),
    ).thenAnswer((_) async => Right([_verse(1)]));
    when(() => repository.getMarks()).thenAnswer(
      (_) async => Right(BibleMarks()),
    );
  }

  Widget app() => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) =>
        const MaterialApp(home: BibleSearchScreen(translationCode: 'LSG')),
  );

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<void> pumpSearch(WidgetTester tester) async {
    setPhoneSize(tester);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
  }

  Future<void> submit(WidgetTester tester, String query) async {
    await tester.enterText(find.byType(TextField), query);
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
  }

  testWidgets('shows the initial hint before any search', (tester) async {
    await pumpSearch(tester);

    expect(find.text('Saisissez un mot ou une référence.'), findsOneWidget);
  });

  testWidgets('shows results with reference and text', (tester) async {
    when(
      () => repository.searchVerses(
        query: 'parole',
        translation: 'LSG',
        page: 1,
        lang: 'fr',
      ),
    ).thenAnswer(
      (_) async => Right(
        BibleSearchPage(verses: [_verse(1), _verse(2)], total: 2),
      ),
    );
    await pumpSearch(tester);

    await submit(tester, 'parole');

    expect(find.text('JHN 1:1'), findsOneWidget);
    expect(find.text('Texte 1'), findsOneWidget);
    expect(find.text('JHN 1:2'), findsOneWidget);
    expect(find.text('Charger plus'), findsNothing);
  });

  testWidgets('shows an empty state when nothing matches', (tester) async {
    when(
      () => repository.searchVerses(
        query: 'inconnu',
        translation: 'LSG',
        page: 1,
        lang: 'fr',
      ),
    ).thenAnswer(
      (_) async => Right(BibleSearchPage(verses: [], total: 0)),
    );
    await pumpSearch(tester);

    await submit(tester, 'inconnu');

    expect(find.text('Aucun verset trouvé.'), findsOneWidget);
  });

  testWidgets('shows an error with retry when search fails', (tester) async {
    when(
      () => repository.searchVerses(
        query: 'parole',
        translation: 'LSG',
        page: 1,
        lang: 'fr',
      ),
    ).thenAnswer(
      (_) async => const Left(NetworkFailure(message: 'Erreur réseau')),
    );
    await pumpSearch(tester);

    await submit(tester, 'parole');

    expect(find.text('Erreur réseau'), findsOneWidget);
    expect(find.text('Réessayer'), findsOneWidget);
  });

  testWidgets('load more requests the next page and appends results', (
    tester,
  ) async {
    when(
      () => repository.searchVerses(
        query: 'parole',
        translation: 'LSG',
        page: 1,
        lang: 'fr',
      ),
    ).thenAnswer(
      (_) async => Right(BibleSearchPage(verses: [_verse(1)], total: 2)),
    );
    when(
      () => repository.searchVerses(
        query: 'parole',
        translation: 'LSG',
        page: 2,
        lang: 'fr',
      ),
    ).thenAnswer(
      (_) async => Right(BibleSearchPage(verses: [_verse(2)], total: 2)),
    );
    await pumpSearch(tester);

    await submit(tester, 'parole');
    expect(find.text('Charger plus'), findsOneWidget);

    await tester.tap(find.text('Charger plus'));
    await tester.pumpAndSettle();

    expect(find.text('Texte 1'), findsOneWidget);
    expect(find.text('Texte 2'), findsOneWidget);
    expect(find.text('Charger plus'), findsNothing);
  });

  testWidgets('tapping a result opens the reader on its book and chapter', (
    tester,
  ) async {
    when(
      () => repository.searchVerses(
        query: 'parole',
        translation: 'LSG',
        page: 1,
        lang: 'fr',
      ),
    ).thenAnswer(
      (_) async => Right(
        BibleSearchPage(verses: [_verse(1, book: 'JHN', chapter: 1)], total: 1),
      ),
    );
    stubReaderReady();
    await pumpSearch(tester);

    await submit(tester, 'parole');
    await tester.tap(find.text('Texte 1'));
    await tester.pumpAndSettle();

    expect(find.byType(BibleReaderScreen), findsOneWidget);
    expect(find.text('Jean 1'), findsOneWidget);
  });
}
