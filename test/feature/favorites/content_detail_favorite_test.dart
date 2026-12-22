import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/favorites/domaine/entities/content_collections.dart';
import 'package:lpdv_tv/feature/favorites/domaine/repository/favorites_repository.dart';
import 'package:lpdv_tv/feature/favorites/domaine/usecase/content_favorite_usecases.dart';
import 'package:lpdv_tv/feature/favorites/presentation/bloc/content_favorite_bloc.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_categorie_content_by_idorslug_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/page/content_detail_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockFavoritesRepository extends Mock implements FavoritesRepository {}

class _MockGetContentUsecase extends Mock
    implements GetCategoriesContentsByIdSlugUsecase {}

ContentCollections _collections({required bool favorite}) => ContentCollections(
  favorite: favorite,
  watchLater: false,
  playlistIds: const [],
);

Content _content(
  String id, {
  required String title,
  String type = 'video',
  String? audioUrl,
  String? videoUrl,
}) => Content(
  id: id,
  title: title,
  slug: id,
  type: type,
  audioUrl: audioUrl,
  videoUrl: videoUrl,
  intervenant: Intervenant(
    id: 'interv-1',
    name: 'Pasteur Test',
    slug: 'pasteur-test',
    title: 'Pasteur',
  ),
);

void main() {
  late _MockFavoritesRepository repository;
  late _MockGetContentUsecase getContentUsecase;

  setUp(() async {
    await getIt.reset();
    repository = _MockFavoritesRepository();
    getContentUsecase = _MockGetContentUsecase();
    getIt.registerFactory<GetCategoriesContentsByIdSlugUsecase>(
      () => getContentUsecase,
    );
    getIt.registerFactory<ContentFavoriteBloc>(
      () => ContentFavoriteBloc(
        getContentCollections: GetContentCollectionsUsecase(repository),
        addFavorite: AddFavoriteUsecase(repository),
        removeFavorite: RemoveFavoriteUsecase(repository),
      ),
    );
  });

  tearDown(() async => getIt.reset());

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  void stubContentUseCase(Content content) {
    when(() => getContentUsecase(any())).thenAnswer((_) async => Right(content));
  }

  void stubCollections(String contentId, {required bool favorite}) {
    when(
      () => repository.getContentCollections(contentId),
    ).thenAnswer((_) async => Right(_collections(favorite: favorite)));
  }

  Widget app(Content content, List<Content> contents) => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(
      home: ContentDetailScreen(content: content, contentsList: contents),
    ),
  );

  testWidgets('shows an active favorite button when the content is favored', (
    tester,
  ) async {
    setPhoneSize(tester);
    final content = _content('c1', title: 'Vidéo test');
    stubContentUseCase(content);
    stubCollections('c1', favorite: true);

    await tester.pumpWidget(app(content, [content]));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border_rounded), findsNothing);
    verify(() => repository.getContentCollections('c1')).called(1);
  });

  testWidgets('shows an inactive favorite button for a non-favored content', (
    tester,
  ) async {
    setPhoneSize(tester);
    final content = _content('c1', title: 'Audio test', type: 'audio');
    stubContentUseCase(content);
    stubCollections('c1', favorite: false);

    await tester.pumpWidget(app(content, [content]));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);
    expect(find.byIcon(Icons.favorite_rounded), findsNothing);
  });

  testWidgets('tapping an inactive button adds the content to favorites', (
    tester,
  ) async {
    setPhoneSize(tester);
    final content = _content('c1', title: 'Vidéo test');
    stubContentUseCase(content);
    stubCollections('c1', favorite: false);
    when(
      () => repository.addFavorite('c1'),
    ).thenAnswer((_) async => Right(FavoriteToggle(on: true)));

    await tester.pumpWidget(app(content, [content]));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('favorite_button')));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
    verify(() => repository.addFavorite('c1')).called(1);
    verifyNever(() => repository.removeFavorite(any()));
  });

  testWidgets('tapping an active button removes the content from favorites', (
    tester,
  ) async {
    setPhoneSize(tester);
    final content = _content('c1', title: 'Audio test', type: 'audio');
    stubContentUseCase(content);
    stubCollections('c1', favorite: true);
    when(
      () => repository.removeFavorite('c1'),
    ).thenAnswer((_) async => Right(FavoriteToggle(on: false)));

    await tester.pumpWidget(app(content, [content]));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('favorite_button')));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);
    verify(() => repository.removeFavorite('c1')).called(1);
    verifyNever(() => repository.addFavorite(any()));
  });

  testWidgets('disables the favorite button while an update is in progress', (
    tester,
  ) async {
    setPhoneSize(tester);
    final content = _content('c1', title: 'Vidéo test');
    final completer = Completer<Either<Failure, FavoriteToggle>>();
    stubContentUseCase(content);
    stubCollections('c1', favorite: false);
    when(() => repository.addFavorite('c1')).thenAnswer((_) => completer.future);

    await tester.pumpWidget(app(content, [content]));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('favorite_button')));
    await tester.pump();

    final button = tester.widget<InkWell>(
      find.byKey(const ValueKey('favorite_button')),
    );
    expect(button.onTap, isNull);
    expect(find.byType(CircularProgressIndicator), findsWidgets);

    completer.complete(Right(FavoriteToggle(on: true)));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
    final enabledButton = tester.widget<InkWell>(
      find.byKey(const ValueKey('favorite_button')),
    );
    expect(enabledButton.onTap, isNotNull);
  });

  testWidgets('shows an error message when the favorite update fails', (
    tester,
  ) async {
    setPhoneSize(tester);
    final content = _content('c1', title: 'Vidéo test');
    stubContentUseCase(content);
    stubCollections('c1', favorite: false);
    when(() => repository.addFavorite('c1')).thenAnswer(
      (_) async => const Left(ServerFailure(message: 'Trop de requêtes')),
    );

    await tester.pumpWidget(app(content, [content]));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('favorite_button')));
    await tester.pumpAndSettle();

    expect(find.text('Trop de requêtes'), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);
  });

  testWidgets('reloads favorite state when switching content', (tester) async {
    setPhoneSize(tester);
    final content = _content(
      'c1',
      title: 'Titre 1',
      audioUrl: 'https://example.com/audio.mp3',
    );
    final next = _content('c2', title: 'Titre 2');
    stubContentUseCase(content);
    stubCollections('c1', favorite: false);
    stubCollections('c2', favorite: true);

    await tester.pumpWidget(app(content, [content, next]));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);

    await tester.ensureVisible(find.text('Titre 2'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Titre 2'));
    await tester.pumpAndSettle();

    expect(find.text('Titre 2'), findsWidgets);
    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
    verify(() => repository.getContentCollections('c2')).called(1);
  });
}
