import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/contents/domaine/repository/contents_repository.dart';
import 'package:lpdv_tv/feature/contents/domaine/usecase/get_contents_usecase.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/contents_catalog_bloc.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/contents_catalog_event.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:mocktail/mocktail.dart';

class _MockContentsRepository extends Mock implements ContentsRepository {}

Content _content(String id, {String title = 'Titre'}) =>
    Content(id: id, title: title, slug: id, type: 'video');

PageContent _page({
  List<Content>? data,
  int page = 1,
  int lastPage = 1,
  int total = 1,
}) => PageContent(
  data: data ?? [_content('content-1', title: 'Titre 1')],
  meta: PageMeta(total: total, page: page, perPage: 12, lastPage: lastPage),
);

void main() {
  late _MockContentsRepository repository;

  setUp(() => repository = _MockContentsRepository());

  ContentsCatalogBloc createBloc() =>
      ContentsCatalogBloc(getContentsUsecase: GetContentsUsecase(repository));

  blocTest<ContentsCatalogBloc, ApiState<PageContent>>(
    'loads the first page of contents',
    build: () {
      when(
        () => repository.getContents(
          type: null,
          sort: null,
          search: null,
          intervenantId: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer((_) async => Right(_page(total: 2, lastPage: 2)));
      return createBloc();
    },
    act: (bloc) => bloc.add(const FetchContentsEvent()),
    expect: () => [
      isA<LoadState<PageContent>>(),
      isA<SuccessState<PageContent>>()
          .having((s) => s.data.data.first.title, 'title', 'Titre 1')
          .having((s) => s.data.meta.lastPage, 'lastPage', 2),
    ],
    verify: (_) {
      verify(
        () => repository.getContents(
          type: null,
          sort: null,
          search: null,
          intervenantId: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).called(1);
    },
  );

  blocTest<ContentsCatalogBloc, ApiState<PageContent>>(
    'change type filters by type and resets to page 1',
    build: () {
      when(
        () => repository.getContents(
          type: 'video',
          sort: null,
          search: null,
          intervenantId: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer((_) async => Right(_page()));
      return createBloc();
    },
    act: (bloc) => bloc.add(const ChangeContentsTypeEvent('video')),
    expect: () => [
      isA<LoadState<PageContent>>(),
      isA<SuccessState<PageContent>>(),
    ],
    verify: (bloc) {
      expect(bloc.currentType, 'video');
      expect(bloc.currentPage, 1);
      verify(
        () => repository.getContents(
          type: 'video',
          sort: null,
          search: null,
          intervenantId: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).called(1);
    },
  );

  blocTest<ContentsCatalogBloc, ApiState<PageContent>>(
    'selecting Tous removes the type filter',
    build: () {
      when(
        () => repository.getContents(
          type: null,
          sort: null,
          search: null,
          intervenantId: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer((_) async => Right(_page()));
      return createBloc();
    },
    seed: () => const ApiState.initial(),
    act: (bloc) => bloc.add(const ChangeContentsTypeEvent(null)),
    expect: () => [
      isA<LoadState<PageContent>>(),
      isA<SuccessState<PageContent>>(),
    ],
    verify: (bloc) => expect(bloc.currentType, isNull),
  );

  blocTest<ContentsCatalogBloc, ApiState<PageContent>>(
    'change sort applies sort and resets to page 1',
    build: () {
      when(
        () => repository.getContents(
          type: null,
          sort: 'popular',
          search: null,
          intervenantId: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer((_) async => Right(_page()));
      return createBloc();
    },
    act: (bloc) {
      bloc.add(const ChangeContentsSortEvent('popular'));
    },
    expect: () => [
      isA<LoadState<PageContent>>(),
      isA<SuccessState<PageContent>>(),
    ],
    verify: (bloc) {
      expect(bloc.currentSort, 'popular');
      expect(bloc.currentPage, 1);
    },
  );

  blocTest<ContentsCatalogBloc, ApiState<PageContent>>(
    'change page loads the requested page',
    build: () {
      when(
        () => repository.getContents(
          type: null,
          sort: null,
          search: null,
          intervenantId: null,
          page: 2,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right(
          _page(
            page: 2,
            total: 24,
            lastPage: 2,
            data: [_content('content-2', title: 'Page 2')],
          ),
        ),
      );
      return createBloc();
    },
    seed: () => ApiState.success(_page(total: 24, lastPage: 2)),
    act: (bloc) => bloc.add(const ChangeContentsPageEvent(2)),
    expect: () => [
      isA<LoadState<PageContent>>(),
      isA<SuccessState<PageContent>>()
          .having((s) => s.data.meta.page, 'page', 2)
          .having((s) => s.data.data.first.title, 'title', 'Page 2'),
    ],
    verify: (bloc) => expect(bloc.currentPage, 2),
  );

  blocTest<ContentsCatalogBloc, ApiState<PageContent>>(
    'change page ignores out-of-bounds pages without calling the API',
    build: () => createBloc(),
    seed: () => ApiState.success(_page(total: 24, lastPage: 2)),
    act: (bloc) => bloc.add(const ChangeContentsPageEvent(3)),
    expect: () => <ApiState<PageContent>>[],
    verify: (_) => verifyNever(
      () => repository.getContents(
        type: null,
        sort: null,
        search: null,
        page: 3,
        perPage: 12,
        lang: 'fr',
      ),
    ),
  );

  blocTest<ContentsCatalogBloc, ApiState<PageContent>>(
    'reports a load failure',
    build: () {
      when(
        () => repository.getContents(
          type: null,
          sort: null,
          search: null,
          intervenantId: null,
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Réseau indisponible')),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const FetchContentsEvent()),
    expect: () => [
      isA<LoadState<PageContent>>(),
      isA<FailedState<PageContent>>().having(
        (s) => s.message,
        'message',
        'Réseau indisponible',
      ),
    ],
  );
}
