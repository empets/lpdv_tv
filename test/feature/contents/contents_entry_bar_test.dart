import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/search_result.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/content_search_bloc.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/content_search_event.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/contents_catalog_bloc.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/contents_catalog_event.dart';
import 'package:lpdv_tv/feature/contents/presentation/page/content_search_screen.dart';
import 'package:lpdv_tv/feature/contents/presentation/page/contents_screen.dart';
import 'package:lpdv_tv/feature/contents/presentation/widget/contents_entry_bar.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:mocktail/mocktail.dart';

class _MockContentsCatalogBloc
    extends MockBloc<ContentsCatalogEvent, ApiState<PageContent>>
    implements ContentsCatalogBloc {}

class _MockContentSearchBloc
    extends MockBloc<ContentSearchEvent, ApiState<SearchResult>>
    implements ContentSearchBloc {}

void main() {
  late _MockContentsCatalogBloc catalogBloc;
  late _MockContentSearchBloc searchBloc;

  setUp(() async {
    await getIt.reset();
    catalogBloc = _MockContentsCatalogBloc();
    searchBloc = _MockContentSearchBloc();
    when(() => catalogBloc.state).thenReturn(const ApiState<PageContent>.load());
    whenListen(
      catalogBloc,
      const Stream<ApiState<PageContent>>.empty(),
      initialState: const ApiState<PageContent>.load(),
    );
    when(
      () => searchBloc.state,
    ).thenReturn(const ApiState<SearchResult>.initial());
    whenListen(
      searchBloc,
      const Stream<ApiState<SearchResult>>.empty(),
      initialState: const ApiState<SearchResult>.initial(),
    );
    getIt.registerFactory<ContentsCatalogBloc>(() => catalogBloc);
    getIt.registerFactory<ContentSearchBloc>(() => searchBloc);
  });

  tearDown(() async => getIt.reset());

  Widget app() => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => const MaterialApp(home: Scaffold(body: ContentsEntryBar())),
  );

  testWidgets('Contenus button opens ContentsScreen', (tester) async {
    await tester.pumpWidget(app());
    await tester.pump();

    await tester.tap(find.text('Contenus'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(ContentsScreen), findsOneWidget);
  });

  testWidgets('search field opens ContentSearchScreen', (tester) async {
    await tester.pumpWidget(app());
    await tester.pump();

    await tester.tap(find.text('Rechercher un contenu...'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(ContentSearchScreen), findsOneWidget);
  });
}
