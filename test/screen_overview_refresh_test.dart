import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/logout_bloc.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_verse_of_the_day_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/event.dart';
import 'package:lpdv_tv/feature/home/domaine/repository/home_repository.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/authen_register_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_home_hero_slides_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_popular_contents_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_upcoming_events_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/live_stream_bloc.dart'
    as home_live;
import 'package:lpdv_tv/feature/home/presentation/page/home_screen.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/repository/intervenants_repository.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/usecase/get_intervenants_usecase.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/repository/library_repository.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_books_usecase.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_shelf_usecase.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_catalog.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/live_screen.dart';
import 'package:lpdv_tv/feature/live/presentation/bloc/live_reminders_bloc.dart'
    as live;
import 'package:lpdv_tv/feature/live/presentation/bloc/live_streams_bloc.dart'
    as live;
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/presentation/bloc/profile_settings_bloc.dart';
import 'package:lpdv_tv/screen_overview.dart';
import 'package:mocktail/mocktail.dart';

class _MockHomeRepository extends Mock implements HomeRepository {}

class _MockLibraryRepository extends Mock implements LibraryRepository {}

class _MockIntervenantsRepository extends Mock
    implements IntervenantsRepository {}

class _MockBibleRepository extends Mock implements BibleRepository {}

class _MockHomeLiveBloc
    extends MockBloc<home_live.LiveStreamEvent, ApiState<List<LiveStream>>>
    implements home_live.LiveStreamBloc {}

class _MockLiveStreamsBloc
    extends MockBloc<live.LiveStreamsEvent, ApiState<LiveCatalog>>
    implements live.LiveStreamsBloc {}

class _MockLiveRemindersBloc
    extends MockBloc<live.LiveRemindersEvent, ApiState<Set<String>>>
    implements live.LiveRemindersBloc {}

class _MockProfileSettingsBloc
    extends MockBloc<ProfileSettingsEvent, ProfileSettingsState>
    implements ProfileSettingsBloc {}

class _MockLogoutBloc extends MockBloc<LogoutEvent, LogoutState>
    implements LogoutBloc {}

void main() {
  late _MockHomeRepository homeRepository;
  late _MockLibraryRepository libraryRepository;
  late _MockIntervenantsRepository intervenantsRepository;
  late _MockBibleRepository bibleRepository;
  late _MockHomeLiveBloc homeLiveBloc;
  late _MockLiveStreamsBloc liveStreamsBloc;
  late _MockLiveRemindersBloc liveRemindersBloc;
  late _MockProfileSettingsBloc profileBloc;
  late _MockLogoutBloc logoutBloc;

  final pageContent = PageContent(
    data: const [],
    meta: PageMeta(total: 0, page: 1, perPage: 10, lastPage: 0),
  );

  setUp(() async {
    await getIt.reset();
    FlutterSecureStorage.setMockInitialValues({});
    homeRepository = _MockHomeRepository();
    libraryRepository = _MockLibraryRepository();
    intervenantsRepository = _MockIntervenantsRepository();
    bibleRepository = _MockBibleRepository();
    homeLiveBloc = _MockHomeLiveBloc();
    liveStreamsBloc = _MockLiveStreamsBloc();
    liveRemindersBloc = _MockLiveRemindersBloc();
    profileBloc = _MockProfileSettingsBloc();
    logoutBloc = _MockLogoutBloc();

    whenListen(
      homeLiveBloc,
      const Stream<ApiState<List<LiveStream>>>.empty(),
      initialState: const ApiState<List<LiveStream>>.initial(),
    );
    whenListen(
      liveStreamsBloc,
      const Stream<ApiState<LiveCatalog>>.empty(),
      initialState: const ApiState<LiveCatalog>.success(
        LiveCatalog(streams: []),
      ),
    );
    whenListen(
      liveRemindersBloc,
      const Stream<ApiState<Set<String>>>.empty(),
      initialState: const ApiState<Set<String>>.success(<String>{}),
    );

    final profileState = ProfileSettingsState(
      profile: MyProfile(
        id: 'user-1',
        name: 'Jean Dupont',
        email: 'jean@example.com',
        followersCount: 0,
        followingCount: 0,
      ),
    );
    when(() => profileBloc.state).thenReturn(profileState);
    whenListen(
      profileBloc,
      const Stream<ProfileSettingsState>.empty(),
      initialState: profileState,
    );
    when(() => logoutBloc.state).thenReturn(const LogoutState());
    whenListen(
      logoutBloc,
      const Stream<LogoutState>.empty(),
      initialState: const LogoutState(),
    );

    when(() => homeRepository.getSlides()).thenAnswer(
      (_) async => Right(<HomeHeroSlide>[
        HomeHeroSlide(
          id: 'slide-1',
          title: 'Bienvenue',
          description: '',
          image: '',
          video: '',
          cta1: '',
          cta2: '',
          ctaLink1: '',
          ctaLink2: '',
          durationSeconds: 10,
        ),
      ]),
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
    getIt.registerFactory<home_live.LiveStreamBloc>(() => homeLiveBloc);
    getIt.registerFactory<live.LiveStreamsBloc>(() => liveStreamsBloc);
    getIt.registerFactory<live.LiveRemindersBloc>(() => liveRemindersBloc);
    getIt.registerFactory<ProfileSettingsBloc>(() => profileBloc);
    getIt.registerFactory<LogoutBloc>(() => logoutBloc);
  });

  tearDown(() async => getIt.reset());

  testWidgets('refresh indicator only notifies the active tab trigger', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) => const MaterialApp(home: OverviewScreen()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    ValueNotifier<int>? triggerFor(Type type) {
      final widget = tester.widget(find.byType(type));
      return switch (widget) {
        HomeScreen(:final refreshTrigger) =>
          refreshTrigger as ValueNotifier<int>?,
        LiveSreen(:final refreshTrigger) =>
          refreshTrigger as ValueNotifier<int>?,
        ParametresScreen(:final refreshTrigger) =>
          refreshTrigger as ValueNotifier<int>?,
        _ => null,
      };
    }

    final homeTrigger = triggerFor(HomeScreen)!;
    expect(homeTrigger.value, 0);

    final indicator = tester.widget<RefreshIndicator>(
      find.byType(RefreshIndicator),
    );
    await indicator.onRefresh();
    await tester.pump();

    expect(homeTrigger.value, 1);

    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.text('En direct'),
      ),
    );
    await tester.pump();
    final liveTrigger = triggerFor(LiveSreen)!;
    expect(liveTrigger.value, 0);
    await indicator.onRefresh();
    await tester.pump();

    expect(homeTrigger.value, 1);
    expect(liveTrigger.value, 1);

    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.text('Compte'),
      ),
    );
    await tester.pump();
    final accountTrigger = triggerFor(ParametresScreen)!;
    expect(accountTrigger.value, 0);
    await indicator.onRefresh();
    await tester.pump();

    expect(homeTrigger.value, 1);
    expect(liveTrigger.value, 1);
    expect(accountTrigger.value, 1);
  });

  testWidgets('overview shell uses the dark palette', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) => MaterialApp(
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.dark,
          home: const OverviewScreen(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    final overviewScaffold = tester.widget<Scaffold>(
      find.byType(Scaffold).first,
    );
    expect(overviewScaffold.backgroundColor, MyPalette.dark.canvas);
    final navBar = tester.widget<BottomNavigationBar>(
      find.byType(BottomNavigationBar),
    );
    expect(navBar.backgroundColor, MyPalette.dark.canvas);

    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.text('En direct'),
      ),
    );
    await tester.pump();

    final liveScaffold = tester.widget<Scaffold>(
      find.descendant(
        of: find.byType(LiveSreen),
        matching: find.byType(Scaffold),
      ),
    );
    expect(liveScaffold.backgroundColor, MyPalette.dark.canvas);
    final appBar = tester.widget<AppBar>(
      find.descendant(
        of: find.byType(LiveSreen),
        matching: find.byType(AppBar),
      ),
    );
    expect(appBar.backgroundColor, MyPalette.dark.canvas);
  });
}
