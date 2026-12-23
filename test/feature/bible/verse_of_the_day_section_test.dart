import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_marks.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_books_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_chapters_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_marks_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_translations_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_verses_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_verse_of_the_day_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/set_bible_mark_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/verse_of_the_day_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_reader_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/widget/verse_of_the_day_section.dart';
import 'package:mocktail/mocktail.dart';

class _MockBibleRepository extends Mock implements BibleRepository {}

BibleVerse _verse() => BibleVerse(
  id: 'v1',
  translationCode: 'LSG',
  book: 'JHN',
  chapter: 3,
  verse: 16,
  text: 'Car Dieu a tant aimé le monde',
);

void main() {
  late _MockBibleRepository repository;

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
  });

  tearDown(() async => getIt.reset());

  Widget app(VerseOfTheDayBloc bloc) => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(
      home: Scaffold(
        body: BlocProvider.value(
          value: bloc,
          child: const VerseOfTheDaySection(),
        ),
      ),
    ),
  );

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('displays the verse of the day with reference and text', (
    tester,
  ) async {
    when(
      () => repository.getVerseOfTheDay(translation: null, lang: 'fr'),
    ).thenAnswer((_) async => Right(_verse()));
    final bloc = VerseOfTheDayBloc(
      getVerseOfTheDayUsecase: GetVerseOfTheDayUsecase(repository),
    )..add(const FetchVerseOfTheDayEvent());
    addTearDown(bloc.close);
    setPhoneSize(tester);

    await tester.pumpWidget(app(bloc));
    await tester.pumpAndSettle();

    expect(find.text('Verset du jour'), findsOneWidget);
    expect(find.text('JHN 3:16'), findsOneWidget);
    expect(find.text('Car Dieu a tant aimé le monde'), findsOneWidget);
    expect(find.text('Lire la Bible'), findsOneWidget);
  });

  testWidgets('is hidden when loading the verse fails', (tester) async {
    when(
      () => repository.getVerseOfTheDay(translation: null, lang: 'fr'),
    ).thenAnswer(
      (_) async => const Left(NetworkFailure(message: 'Réseau')),
    );
    final bloc = VerseOfTheDayBloc(
      getVerseOfTheDayUsecase: GetVerseOfTheDayUsecase(repository),
    )..add(const FetchVerseOfTheDayEvent());
    addTearDown(bloc.close);
    setPhoneSize(tester);

    await tester.pumpWidget(app(bloc));
    await tester.pumpAndSettle();

    expect(find.text('Verset du jour'), findsNothing);
    expect(find.text('Lire la Bible'), findsNothing);
  });

  testWidgets('tapping Lire la Bible opens the reader', (tester) async {
    when(
      () => repository.getVerseOfTheDay(translation: null, lang: 'fr'),
    ).thenAnswer((_) async => Right(_verse()));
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
    when(() => repository.getMarks()).thenAnswer(
      (_) async => Right(BibleMarks()),
    );
    final bloc = VerseOfTheDayBloc(
      getVerseOfTheDayUsecase: GetVerseOfTheDayUsecase(repository),
    )..add(const FetchVerseOfTheDayEvent());
    addTearDown(bloc.close);
    setPhoneSize(tester);

    await tester.pumpWidget(app(bloc));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lire la Bible'));
    await tester.pumpAndSettle();

    expect(find.byType(BibleReaderScreen), findsOneWidget);
  });

  test('state is initial before fetching', () {
    final bloc = VerseOfTheDayBloc(
      getVerseOfTheDayUsecase: GetVerseOfTheDayUsecase(repository),
    );
    addTearDown(bloc.close);
    expect(bloc.state, const ApiState<BibleVerse?>.initial());
  });
}
