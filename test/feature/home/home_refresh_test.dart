import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_marks.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_books_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_chapters_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_marks_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_translations_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_verses_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_reading_plans_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_verse_of_the_day_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/set_bible_mark_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plans_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_reader_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/reading_plans_screen.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/event.dart';
import 'package:lpdv_tv/feature/home/domaine/repository/home_repository.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/authen_register_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_home_hero_slides_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_popular_contents_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_upcoming_events_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/live_stream_bloc.dart';
import 'package:lpdv_tv/feature/home/presentation/page/home_screen.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/repository/intervenants_repository.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/usecase/get_intervenants_usecase.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/repository/library_repository.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_books_usecase.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_shelf_usecase.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:mocktail/mocktail.dart';

class _MockHomeRepository extends Mock implements HomeRepository {}

class _MockLibraryRepository extends Mock implements LibraryRepository {}

class _MockIntervenantsRepository extends Mock
    implements IntervenantsRepository {}

class _MockLiveStreamBloc
    extends MockBloc<LiveStreamEvent, ApiState<List<LiveStream>>>
    implements LiveStreamBloc {}

class _MockBibleRepository extends Mock implements BibleRepository {}

void main() {
  late _MockHomeRepository homeRepository;
  late _MockLibraryRepository libraryRepository;
  late _MockIntervenantsRepository intervenantsRepository;
  late _MockBibleRepository bibleRepository;
  late _MockLiveStreamBloc liveStreamBloc;
  List<HomeHeroSlide>? slidesOverride;

  final pageContent = PageContent(
    data: const [],
    meta: PageMeta(total: 0, page: 1, perPage: 10, lastPage: 0),
  );

  HomeHeroSlide slide({String cta1 = '', String ctaLink1 = ''}) =>
      HomeHeroSlide(
        id: 'slide-1',
        title: 'Bienvenue',
        description: '',
        image: '',
        video: '',
        cta1: cta1,
        cta2: '',
        ctaLink1: ctaLink1,
        ctaLink2: '',
        durationSeconds: 10,
      );

  setUp(() async {
    await getIt.reset();
    homeRepository = _MockHomeRepository();
    libraryRepository = _MockLibraryRepository();
    intervenantsRepository = _MockIntervenantsRepository();
    bibleRepository = _MockBibleRepository();
    liveStreamBloc = _MockLiveStreamBloc();
    slidesOverride = null;
    whenListen(
      liveStreamBloc,
      const Stream<ApiState<List<LiveStream>>>.empty(),
      initialState: const ApiState<List<LiveStream>>.initial(),
    );

    when(() => homeRepository.getSlides()).thenAnswer(
      (_) async => Right(<HomeHeroSlide>[slidesOverride?.first ?? slide()]),
    );
    when(
      () => bibleRepository.getVerseOfTheDay(
        translation: any(named: 'translation'),
        lang: any(named: 'lang'),
      ),
    ).thenAnswer(
      (_) async => Right(
        BibleVerse(
          id: 'v1',
          translationCode: 'LSG',
          book: 'JHN',
          chapter: 3,
          verse: 16,
          text: 'Car Dieu a tant aimé le monde',
        ),
      ),
    );
    when(() => bibleRepository.getTranslations()).thenAnswer(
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
      () => bibleRepository.getBooks(
        translation: any(named: 'translation'),
        lang: any(named: 'lang'),
      ),
    ).thenAnswer((_) async => Right(const []));
    when(() => bibleRepository.getMarks()).thenAnswer(
      (_) async => Right(BibleMarks()),
    );
    when(() => bibleRepository.getReadingPlans()).thenAnswer(
      (_) async => Right(const []),
    );
    when(
      () => homeRepository.getCategoriesContents(),
    ).thenAnswer((_) async => Right(pageContent));
    when(
      () => homeRepository.getPopularContents(),
    ).thenAnswer((_) async => Right(pageContent));
    when(
      () => homeRepository.getUpcomingEvents(),
    ).thenAnswer((_) async => const Right(<Event>[]));
    when(
      () => libraryRepository.getBooks(
        format: any(named: 'format'),
        free: any(named: 'free'),
        author: any(named: 'author'),
        lang: any(named: 'lang'),
      ),
    ).thenAnswer((_) async => const Right(<Book>[]));
    when(
      () => libraryRepository.getShelf(lang: any(named: 'lang')),
    ).thenAnswer((_) async => const Right(<Book>[]));
    when(
      () => intervenantsRepository.getIntervenants(
        role: any(named: 'role'),
        lang: any(named: 'lang'),
      ),
    ).thenAnswer((_) async => const Right(<Intervenant>[]));

    getIt.registerLazySingleton<GetHomeHeroSlidesUsecase>(
      () => GetHomeHeroSlidesUsecase(homeRepository),
    );
    getIt.registerLazySingleton<GetCategoriesContentsUsecase>(
      () => GetCategoriesContentsUsecase(homeRepository),
    );
    getIt.registerLazySingleton<GetBooksUsecase>(
      () => GetBooksUsecase(libraryRepository),
    );
    getIt.registerLazySingleton<GetShelfUsecase>(
      () => GetShelfUsecase(libraryRepository),
    );
    getIt.registerLazySingleton<GetPopularContentsUsecase>(
      () => GetPopularContentsUsecase(homeRepository),
    );
    getIt.registerLazySingleton<GetUpcomingEventsUsecase>(
      () => GetUpcomingEventsUsecase(homeRepository),
    );
    getIt.registerLazySingleton<GetIntervenantsUsecase>(
      () => GetIntervenantsUsecase(intervenantsRepository),
    );
    getIt.registerLazySingleton<GetVerseOfTheDayUsecase>(
      () => GetVerseOfTheDayUsecase(bibleRepository),
    );
    getIt.registerFactory<BibleReaderBloc>(
      () => BibleReaderBloc(
        getBibleTranslationsUsecase: GetBibleTranslationsUsecase(
          bibleRepository,
        ),
        getBibleBooksUsecase: GetBibleBooksUsecase(bibleRepository),
        getBibleChaptersUsecase: GetBibleChaptersUsecase(bibleRepository),
        getBibleVersesUsecase: GetBibleVersesUsecase(bibleRepository),
      ),
    );
    getIt.registerFactory<BibleBookmarksBloc>(
      () => BibleBookmarksBloc(
        getBibleMarksUsecase: GetBibleMarksUsecase(bibleRepository),
        setBibleMarkUsecase: SetBibleMarkUsecase(bibleRepository),
      ),
    );
    getIt.registerFactory<ReadingPlansBloc>(
      () => ReadingPlansBloc(
        getReadingPlansUsecase: GetReadingPlansUsecase(bibleRepository),
      ),
    );
    getIt.registerFactory<LiveStreamBloc>(() => liveStreamBloc);
  });

  tearDown(() async => getIt.reset());

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Widget app(ValueNotifier<int> trigger, {ThemeData? theme}) => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(
      theme: theme,
      home: Scaffold(
        body: RefreshIndicator(
          onRefresh: () async {
            trigger.value++;
          },
          child: HomeScreen(refreshTrigger: trigger),
        ),
      ),
    ),
  );

  void verifyHomeRequests({int count = 1}) {
    verify(() => homeRepository.getSlides()).called(count);
    verify(() => homeRepository.getCategoriesContents()).called(count);
    verify(
      () => libraryRepository.getBooks(
        format: any(named: 'format'),
        free: any(named: 'free'),
        author: any(named: 'author'),
        lang: any(named: 'lang'),
      ),
    ).called(count);
    verify(() => homeRepository.getPopularContents()).called(count);
    verify(() => homeRepository.getUpcomingEvents()).called(count);
    verify(
      () => intervenantsRepository.getIntervenants(
        role: any(named: 'role'),
        lang: any(named: 'lang'),
      ),
    ).called(count);
  }

  testWidgets('reloads every home section when the trigger fires', (
    tester,
  ) async {
    setPhoneSize(tester);
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(trigger));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    verifyHomeRequests();
    verify(() => liveStreamBloc.add(const FetchLiveStreamsEvent())).called(1);

    clearInteractions(homeRepository);
    clearInteractions(libraryRepository);
    clearInteractions(intervenantsRepository);
    clearInteractions(liveStreamBloc);

    trigger.value++;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    verifyHomeRequests();
    verify(() => liveStreamBloc.add(const FetchLiveStreamsEvent())).called(1);
  });

  testWidgets('pull gesture refreshes short home content', (tester) async {
    setPhoneSize(tester);
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(trigger));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    clearInteractions(homeRepository);
    clearInteractions(libraryRepository);
    clearInteractions(intervenantsRepository);
    clearInteractions(liveStreamBloc);

    await tester.fling(
      find.byType(SingleChildScrollView).first,
      const Offset(0, 350),
      1000,
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(trigger.value, 1);
    verifyHomeRequests();
    verify(() => liveStreamBloc.add(const FetchLiveStreamsEvent())).called(1);
  });

  testWidgets('hero CTA /bible opens the bible reader', (tester) async {
    setPhoneSize(tester);
    slidesOverride = [slide(cta1: 'Lire', ctaLink1: '/bible')];
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(trigger));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('Lire'));
    await tester.pumpAndSettle();

    expect(find.byType(BibleReaderScreen), findsOneWidget);
  });

  testWidgets('hero CTA /reading-plans opens the reading plans list', (
    tester,
  ) async {
    setPhoneSize(tester);
    slidesOverride = [slide(cta1: 'Plans', ctaLink1: '/reading-plans')];
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(trigger));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('Plans'));
    await tester.pumpAndSettle();

    expect(find.byType(ReadingPlansScreen), findsOneWidget);
  });

  testWidgets('home uses the dark palette in dark theme', (tester) async {
    setPhoneSize(tester);
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(trigger, theme: AppTheme.dark));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final background = tester.widget<ColoredBox>(
      find
          .descendant(
            of: find.byType(HomeScreen),
            matching: find.byType(ColoredBox),
          )
          .first,
    );
    expect(background.color, MyPalette.dark.canvas);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
