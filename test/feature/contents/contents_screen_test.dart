import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/contents_catalog_bloc.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/contents_catalog_event.dart';
import 'package:lpdv_tv/feature/contents/presentation/page/contents_screen.dart';
import 'package:lpdv_tv/feature/favorites/presentation/bloc/content_favorite_bloc.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_categorie_content_by_idorslug_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/page/content_detail_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockContentsCatalogBloc
    extends MockBloc<ContentsCatalogEvent, ApiState<PageContent>>
    implements ContentsCatalogBloc {}

class _MockGetContentUsecase extends Mock
    implements GetCategoriesContentsByIdSlugUsecase {}

class _MockContentFavoriteBloc
    extends MockBloc<ContentFavoriteEvent, ContentFavoriteState>
    implements ContentFavoriteBloc {}

Content _content(String id, {String title = 'Titre'}) => Content(
  id: id,
  title: title,
  slug: id,
  type: 'video',
  intervenant: Intervenant(
    id: 'interv-1',
    name: 'Pasteur Test',
    slug: 'pasteur-test',
  ),
);

PageContent _page({
  List<Content>? data,
  int page = 1,
  int lastPage = 2,
  int total = 24,
}) => PageContent(
  data: data ?? [_content('content-1', title: 'Titre 1')],
  meta: PageMeta(total: total, page: page, perPage: 12, lastPage: lastPage),
);

void main() {
  late _MockContentsCatalogBloc catalogBloc;
  late _MockGetContentUsecase getContentUsecase;
  late _MockContentFavoriteBloc favoriteBloc;

  setUp(() async {
    await getIt.reset();
    catalogBloc = _MockContentsCatalogBloc();
    getContentUsecase = _MockGetContentUsecase();
    favoriteBloc = _MockContentFavoriteBloc();
    when(() => favoriteBloc.state).thenReturn(const ContentFavoriteState());
    whenListen(
      favoriteBloc,
      const Stream<ContentFavoriteState>.empty(),
      initialState: const ContentFavoriteState(),
    );
    getIt.registerFactory<ContentsCatalogBloc>(() => catalogBloc);
    getIt.registerFactory<GetCategoriesContentsByIdSlugUsecase>(
      () => getContentUsecase,
    );
    getIt.registerFactory<ContentFavoriteBloc>(() => favoriteBloc);
  });

  tearDown(() async => getIt.reset());

  void stubBloc(ApiState<PageContent> state) {
    when(() => catalogBloc.state).thenReturn(state);
    whenListen(
      catalogBloc,
      const Stream<ApiState<PageContent>>.empty(),
      initialState: state,
    );
  }

  Widget app() => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => const MaterialApp(home: ContentsScreen()),
  );

  testWidgets('shows a loader while contents are loading', (tester) async {
    stubBloc(const ApiState<PageContent>.load());
    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows an empty state when no content matches', (tester) async {
    stubBloc(
      ApiState.success(
        _page(data: <Content>[], total: 0, lastPage: 1),
      ),
    );
    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.text('Aucun contenu trouvé.'), findsOneWidget);
  });

  testWidgets('shows an error message with a retry action', (tester) async {
    stubBloc(const ApiState<PageContent>.failed('Erreur réseau'));
    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.text('Erreur réseau'), findsOneWidget);
    expect(find.text('Réessayer'), findsOneWidget);
  });

  testWidgets('renders content cards, filters, sorts and pagination controls', (
    tester,
  ) async {
    stubBloc(
      ApiState.success(
        _page(
          data: [
            _content('content-1', title: 'Titre 1'),
            _content('content-2', title: 'Titre 2'),
          ],
        ),
      ),
    );
    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.text('Titre 1'), findsOneWidget);
    expect(find.text('Titre 2'), findsOneWidget);
    expect(find.text('Tous'), findsOneWidget);
    expect(find.text('Vidéos'), findsOneWidget);
    expect(find.text('Audio'), findsOneWidget);
    expect(find.text('Articles'), findsOneWidget);
    expect(find.text('Page 1 / 2'), findsOneWidget);

    final previous = tester.widget<TextButton>(
      find.widgetWithText(TextButton, 'Précédent'),
    );
    final next = tester.widget<TextButton>(
      find.widgetWithText(TextButton, 'Suivant'),
    );
    expect(previous.onPressed, isNull);
    expect(next.onPressed, isNotNull);
  });

  testWidgets('tapping a content opens the detail screen', (tester) async {
    final item = _content('content-1', title: 'Titre 1');
    stubBloc(ApiState.success(_page(data: [item])));
    when(() => getContentUsecase('content-1')).thenAnswer(
      (_) async => Right(item),
    );

    await tester.pumpWidget(app());
    await tester.pump();

    await tester.tap(find.text('Titre 1'));
    await tester.pumpAndSettle();

    expect(find.byType(ContentDetailScreen), findsOneWidget);
  });
}
