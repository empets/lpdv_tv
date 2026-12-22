import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/search_result.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/content_search_bloc.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/content_search_event.dart';
import 'package:lpdv_tv/feature/contents/presentation/page/content_search_screen.dart';
import 'package:lpdv_tv/feature/favorites/presentation/bloc/content_favorite_bloc.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_categorie_content_by_idorslug_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/page/content_detail_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockContentSearchBloc
    extends MockBloc<ContentSearchEvent, ApiState<SearchResult>>
    implements ContentSearchBloc {}

class _MockGetContentUsecase extends Mock
    implements GetCategoriesContentsByIdSlugUsecase {}

class _MockContentFavoriteBloc
    extends MockBloc<ContentFavoriteEvent, ContentFavoriteState>
    implements ContentFavoriteBloc {}

SearchHit _hit({String id = 'hit-1', String title = 'La grâce'}) =>
    SearchHit(id: id, title: title, type: 'article');

SearchResult _result({
  List<SearchHit>? data,
  int total = 1,
  int page = 1,
  int perPage = 12,
  String query = 'grace',
}) => SearchResult(
  data: data ?? [_hit()],
  meta: SearchMeta(total: total, page: page, perPage: perPage, query: query),
);

void main() {
  late _MockContentSearchBloc searchBloc;
  late _MockGetContentUsecase getContentUsecase;
  late _MockContentFavoriteBloc favoriteBloc;

  setUpAll(() {
    registerFallbackValue(const SearchContentsEvent(query: ''));
    registerFallbackValue(const ChangeSearchTypeEvent(null));
    registerFallbackValue(const ChangeSearchPageEvent(1));
  });

  setUp(() async {
    await getIt.reset();
    searchBloc = _MockContentSearchBloc();
    getContentUsecase = _MockGetContentUsecase();
    favoriteBloc = _MockContentFavoriteBloc();
    when(() => favoriteBloc.state).thenReturn(const ContentFavoriteState());
    whenListen(
      favoriteBloc,
      const Stream<ContentFavoriteState>.empty(),
      initialState: const ContentFavoriteState(),
    );
    getIt.registerFactory<ContentSearchBloc>(() => searchBloc);
    getIt.registerFactory<GetCategoriesContentsByIdSlugUsecase>(
      () => getContentUsecase,
    );
    getIt.registerFactory<ContentFavoriteBloc>(() => favoriteBloc);
  });

  tearDown(() async => getIt.reset());

  void stubBloc(ApiState<SearchResult> state) {
    when(() => searchBloc.state).thenReturn(state);
    whenListen(
      searchBloc,
      const Stream<ApiState<SearchResult>>.empty(),
      initialState: state,
    );
  }

  Widget app() => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => const MaterialApp(home: ContentSearchScreen()),
  );

  testWidgets('shows a prompt before any search', (tester) async {
    stubBloc(const ApiState<SearchResult>.initial());
    await tester.pumpWidget(app());
    await tester.pump();

    expect(
      find.text('Saisissez un mot-clé pour rechercher.'),
      findsOneWidget,
    );
  });

  testWidgets('submits the typed query when Search is pressed', (tester) async {
    stubBloc(const ApiState<SearchResult>.initial());
    await tester.pumpWidget(app());
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'grace');
    await tester.tap(find.byIcon(Icons.arrow_circle_right_rounded));
    await tester.pump();

    verify(
      () => searchBloc.add(
        any(
          that: isA<SearchContentsEvent>().having(
            (event) => event.query,
            'query',
            'grace',
          ),
        ),
      ),
    ).called(1);
  });

  testWidgets('shows an empty state when no result is returned', (
    tester,
  ) async {
    stubBloc(
      ApiState.success(
        _result(data: <SearchHit>[], total: 0, query: 'inconnu'),
      ),
    );
    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.text('Aucun résultat.'), findsOneWidget);
  });

  testWidgets('shows the API error message', (tester) async {
    stubBloc(const ApiState<SearchResult>.failed('Trop de requêtes'));
    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.text('Trop de requêtes'), findsOneWidget);
  });

  testWidgets('renders hits with type labels and pagination', (tester) async {
    stubBloc(
      ApiState.success(
        _result(
          data: [
            _hit(id: 'hit-1', title: 'La grâce'),
            SearchHit(id: 'hit-2', title: 'Louange', type: 'video'),
          ],
          total: 30,
          page: 1,
          perPage: 12,
        ),
      ),
    );
    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.text('La grâce'), findsOneWidget);
    expect(find.text('Louange'), findsOneWidget);
    expect(find.text('Article'), findsOneWidget);
    expect(find.text('Vidéo'), findsOneWidget);
    expect(find.text('Page 1 / 3'), findsOneWidget);

    await tester.tap(find.text('Suivant'));
    await tester.pump();

    verify(
      () => searchBloc.add(
        any(
          that: isA<ChangeSearchPageEvent>().having(
            (event) => event.page,
            'page',
            2,
          ),
        ),
      ),
    ).called(1);
  });

  testWidgets('selecting a type updates the chip and forwards the type', (
    tester,
  ) async {
    stubBloc(const ApiState<SearchResult>.initial());
    await tester.pumpWidget(app());
    await tester.pump();

    await tester.tap(find.text('Vidéos'));
    await tester.pump();

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Text &&
            widget.data == 'Vidéos' &&
            widget.style?.color == const Color(0xFF000000),
      ),
      findsOneWidget,
    );
    verify(
      () => searchBloc.add(
        any(
          that: isA<ChangeSearchTypeEvent>().having(
            (event) => event.type,
            'type',
            'video',
          ),
        ),
      ),
    ).called(1);

    await tester.enterText(find.byType(TextField), 'grace');
    await tester.tap(find.byIcon(Icons.arrow_circle_right_rounded));
    await tester.pump();

    verify(
      () => searchBloc.add(
        any(
          that: isA<SearchContentsEvent>()
              .having((event) => event.query, 'query', 'grace')
              .having((event) => event.type, 'type', 'video'),
        ),
      ),
    ).called(1);
  });

  testWidgets('selecting Tous after a typed search clears the type filter', (
    tester,
  ) async {
    stubBloc(ApiState.success(_result()));
    await tester.pumpWidget(app());
    await tester.pump();

    await tester.tap(find.text('Audio'));
    await tester.pump();
    await tester.tap(find.text('Tous'));
    await tester.pump();

    verify(
      () => searchBloc.add(
        any(
          that: isA<ChangeSearchTypeEvent>().having(
            (event) => event.type,
            'type',
            null,
          ),
        ),
      ),
    ).called(1);
  });

  testWidgets('tapping a hit loads the content and opens the detail screen', (
    tester,
  ) async {
    final fullContent = Content(
      id: 'hit-1',
      title: 'Titre complet',
      slug: 'titre-complet',
      type: 'article',
      description: 'Description complète',
    );
    stubBloc(ApiState.success(_result()));
    when(
      () => getContentUsecase('hit-1'),
    ).thenAnswer((_) async => Right(fullContent));

    await tester.pumpWidget(app());
    await tester.pump();

    await tester.tap(find.text('La grâce'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.byType(ContentDetailScreen), findsOneWidget);
    expect(find.text('Titre complet'), findsWidgets);
  });
}
