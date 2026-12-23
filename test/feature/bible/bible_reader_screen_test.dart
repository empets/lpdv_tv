import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_chapter.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_marks.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_books_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_chapters_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_marks_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_translations_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_verses_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/set_bible_mark_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_reader_screen.dart';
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

  setUp(() async {
    await getIt.reset();
    repository = _MockBibleRepository();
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
    when(() => repository.getMarks()).thenAnswer(
      (_) async => Right(BibleMarks()),
    );
  });

  tearDown(() async => getIt.reset());

  void stubDefaults({
    String translation = 'LSG',
    List<BibleTranslation>? translations,
  }) {
    when(() => repository.getTranslations()).thenAnswer(
      (_) async => Right(translations ?? [lsg, kjv]),
    );
    when(
      () => repository.getBooks(translation: translation, lang: 'fr'),
    ).thenAnswer(
      (_) async => Right([
        _book('JHN', name: 'Jean', testament: 'NT'),
        _book('GEN', name: 'Genèse', testament: 'AT'),
      ]),
    );
    when(
      () => repository.getChapters('JHN', translation: translation),
    ).thenAnswer(
      (_) async => Right([_chapter(1), _chapter(2), _chapter(3)]),
    );
    when(
      () => repository.getVerses('JHN', 2, translation: translation),
    ).thenAnswer((_) async => Right([_verse('JHN', 2, 1)]));
    when(
      () => repository.getVerses('JHN', 3, translation: translation),
    ).thenAnswer((_) async => Right([_verse('JHN', 3, 1)]));
    when(() => repository.getMarks()).thenAnswer(
      (_) async => Right(BibleMarks()),
    );
  }

  Widget app() => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => const MaterialApp(home: BibleReaderScreen()),
  );

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<void> pumpReader(WidgetTester tester) async {
    setPhoneSize(tester);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
  }

  testWidgets('shows a loader while translations are loading', (tester) async {
    setPhoneSize(tester);
    final completer = Completer<Either<Failure, List<BibleTranslation>>>();
    when(() => repository.getTranslations()).thenAnswer((_) => completer.future);

    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    completer.complete(Right([lsg]));
    when(() => repository.getBooks(translation: 'LSG', lang: 'fr')).thenAnswer(
      (_) async => Right([_book('JHN', name: 'Jean')]),
    );
    await tester.pumpAndSettle();
  });

  testWidgets('shows an error with retry when translations fail', (
    tester,
  ) async {
    when(() => repository.getTranslations()).thenAnswer(
      (_) async => const Left(NetworkFailure(message: 'Erreur réseau')),
    );
    await pumpReader(tester);

    expect(find.text('Erreur réseau'), findsOneWidget);
    expect(find.text('Réessayer'), findsOneWidget);
  });

  testWidgets('navigates books grouped by testament to chapters and verses', (
    tester,
  ) async {
    stubDefaults();
    await pumpReader(tester);

    expect(find.text('Ancien Testament'), findsOneWidget);
    expect(find.text('Nouveau Testament'), findsOneWidget);
    expect(find.text('Jean'), findsOneWidget);
    expect(find.text('Genèse'), findsOneWidget);
    expect(find.text('LSG'), findsOneWidget);

    await tester.tap(find.text('Jean'));
    await tester.pumpAndSettle();

    expect(find.text('Jean — Chapitres'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);

    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();

    expect(find.text('Jean 2'), findsOneWidget);
    expect(find.text('Texte JHN 2:1'), findsOneWidget);
  });

  testWidgets('next and previous chapter actions load neighbouring chapters', (
    tester,
  ) async {
    stubDefaults();
    await pumpReader(tester);

    await tester.tap(find.text('Jean'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Chapitre suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Jean 3'), findsOneWidget);
    expect(find.text('Texte JHN 3:1'), findsOneWidget);

    await tester.tap(find.byTooltip('Chapitre précédent'));
    await tester.pumpAndSettle();
    expect(find.text('Jean 2'), findsOneWidget);

    verify(
      () => repository.getVerses('JHN', 2, translation: 'LSG'),
    ).called(2);
    verify(
      () => repository.getVerses('JHN', 3, translation: 'LSG'),
    ).called(1);
  });

  testWidgets('changing translation reloads books with the new code', (
    tester,
  ) async {
    stubDefaults();
    stubDefaults(translation: 'KJV');
    await pumpReader(tester);

    await tester.tap(find.text('LSG'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('KJV - Traduction KJV'));
    await tester.pumpAndSettle();

    verify(
      () => repository.getBooks(translation: 'KJV', lang: 'fr'),
    ).called(1);
    expect(find.text('KJV'), findsOneWidget);
  });

  testWidgets('bookmark action toggles the verse mark', (tester) async {
    stubDefaults();
    when(
      () => repository.setMark(
        book: 'JHN',
        chapter: 2,
        verse: 1,
        bookmarked: true,
      ),
    ).thenAnswer((_) async => Right(unit));
    await pumpReader(tester);

    await tester.tap(find.text('Jean'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Marquer ce verset'));
    await tester.pumpAndSettle();

    verify(
      () => repository.setMark(
        book: 'JHN',
        chapter: 2,
        verse: 1,
        bookmarked: true,
      ),
    ).called(1);
    expect(find.byTooltip('Retirer le marque-page'), findsOneWidget);
  });

  testWidgets('back action steps back from verses to chapters to books', (
    tester,
  ) async {
    stubDefaults();
    await pumpReader(tester);

    await tester.tap(find.text('Jean'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();
    expect(find.text('Jean 2'), findsOneWidget);

    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();
    expect(find.text('Jean — Chapitres'), findsOneWidget);

    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();
    expect(find.text('Ancien Testament'), findsOneWidget);
  });
}
