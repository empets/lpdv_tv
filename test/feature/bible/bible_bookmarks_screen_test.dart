import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_marks.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/verse_ref.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_books_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_chapters_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_marks_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_translations_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_verses_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/set_bible_mark_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_bookmarks_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_reader_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockBibleRepository extends Mock implements BibleRepository {}

void main() {
  late _MockBibleRepository repository;

  setUp(() async {
    await getIt.reset();
    repository = _MockBibleRepository();
    getIt.registerFactory<BibleBookmarksBloc>(
      () => BibleBookmarksBloc(
        getBibleMarksUsecase: GetBibleMarksUsecase(repository),
        setBibleMarkUsecase: SetBibleMarkUsecase(repository),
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
  });

  tearDown(() async => getIt.reset());

  Widget app() => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) =>
        const MaterialApp(home: BibleBookmarksScreen(translation: 'LSG')),
  );

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<void> pumpBookmarks(WidgetTester tester) async {
    setPhoneSize(tester);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
  }

  testWidgets('shows the list of bookmarks', (tester) async {
    when(() => repository.getMarks()).thenAnswer(
      (_) async => Right(
        BibleMarks(
          bookmarks: [
            VerseRef(book: 'JHN', chapter: 1, verse: 1),
            VerseRef(book: 'GEN', chapter: 2, verse: 3),
          ],
        ),
      ),
    );
    await pumpBookmarks(tester);

    expect(find.text('JHN 1:1'), findsOneWidget);
    expect(find.text('GEN 2:3'), findsOneWidget);
  });

  testWidgets('shows an empty state when there is no bookmark', (tester) async {
    when(() => repository.getMarks()).thenAnswer(
      (_) async => Right(BibleMarks()),
    );
    await pumpBookmarks(tester);

    expect(find.text('Aucun marque-page.'), findsOneWidget);
  });

  testWidgets('shows an error with retry when loading fails', (tester) async {
    when(() => repository.getMarks()).thenAnswer(
      (_) async => const Left(NetworkFailure(message: 'Erreur réseau')),
    );
    await pumpBookmarks(tester);

    expect(find.text('Erreur réseau'), findsOneWidget);
    expect(find.text('Réessayer'), findsOneWidget);
  });

  testWidgets('tapping a bookmark opens the reader on its chapter', (
    tester,
  ) async {
    when(() => repository.getMarks()).thenAnswer(
      (_) async => Right(
        BibleMarks(bookmarks: [VerseRef(book: 'JHN', chapter: 1, verse: 1)]),
      ),
    );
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
    ).thenAnswer(
      (_) async => Right([
        BibleVerse(
          id: 'v1',
          translationCode: 'LSG',
          book: 'JHN',
          chapter: 1,
          verse: 1,
          text: 'Texte',
        ),
      ]),
    );
    await pumpBookmarks(tester);

    await tester.tap(find.text('JHN 1:1'));
    await tester.pumpAndSettle();

    expect(find.byType(BibleReaderScreen), findsOneWidget);
    expect(find.text('Jean 1'), findsOneWidget);
  });
}
