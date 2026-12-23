import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';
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

void main() {
  late _MockHomeRepository homeRepository;
  late _MockLibraryRepository libraryRepository;
  late _MockIntervenantsRepository intervenantsRepository;
  late _MockLiveStreamBloc liveStreamBloc;

  final pageContent = PageContent(
    data: const [],
    meta: PageMeta(total: 0, page: 1, perPage: 10, lastPage: 0),
  );

  setUp(() async {
    await getIt.reset();
    homeRepository = _MockHomeRepository();
    libraryRepository = _MockLibraryRepository();
    intervenantsRepository = _MockIntervenantsRepository();
    liveStreamBloc = _MockLiveStreamBloc();
    whenListen(
      liveStreamBloc,
      const Stream<ApiState<List<LiveStream>>>.empty(),
      initialState: const ApiState<List<LiveStream>>.initial(),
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
