import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/repository/library_repository.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_book_download_usecase.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_book_usecase.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_books_usecase.dart';
import 'package:lpdv_tv/feature/library/presentation/bloc/library_browse_bloc.dart';
import 'package:lpdv_tv/feature/library/presentation/page/book_detail_screen.dart';
import 'package:lpdv_tv/feature/library/presentation/page/library_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockLibraryRepository extends Mock implements LibraryRepository {}

class _MockGetBookUsecase extends Mock implements GetBookUsecase {}

class _MockGetBookDownloadUsecase extends Mock
    implements GetBookDownloadUsecase {}

Book _book(
  String id, {
  required String title,
  String format = 'papier',
  double? priceCents,
  String? currency = 'XOF',
  bool? isFree,
  String? description,
  String? authorName,
  String? coverUrl,
  String? category,
}) => Book(
  id: id,
  slug: id,
  title: title,
  format: format,
  description: description,
  coverUrl: coverUrl,
  author: authorName == null
      ? null
      : BookAuthor(id: 'author-1', name: authorName, slug: 'author-1'),
  priceCents: priceCents ?? 2000000,
  currency: currency,
  isFree: isFree ?? false,
  category: category,
);

void main() {
  late _MockLibraryRepository repository;
  late _MockGetBookUsecase getBookUsecase;
  late _MockGetBookDownloadUsecase getBookDownloadUsecase;

  setUpAll(() {
    registerFallbackValue(const GetBookParams(idOrSlug: ''));
  });

  setUp(() async {
    await getIt.reset();
    repository = _MockLibraryRepository();
    getBookUsecase = _MockGetBookUsecase();
    getBookDownloadUsecase = _MockGetBookDownloadUsecase();
    getIt.registerFactory<LibraryBrowseBloc>(
      () => LibraryBrowseBloc(getBooksUsecase: GetBooksUsecase(repository)),
    );
    getIt.registerFactory<GetBookUsecase>(() => getBookUsecase);
    getIt.registerFactory<GetBookDownloadUsecase>(() => getBookDownloadUsecase);
  });

  tearDown(() async => getIt.reset());

  void stubBooks({String? format, required List<Book> books}) {
    when(
      () => repository.getBooks(
        format: format,
        free: null,
        author: null,
        lang: 'fr',
      ),
    ).thenAnswer((_) async => Right(books));
  }

  Widget app() => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => const MaterialApp(home: LibraryScreen()),
  );

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<void> pumpLibrary(WidgetTester tester) async {
    setPhoneSize(tester);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
  }

  testWidgets('shows a loader while books are loading', (tester) async {
    setPhoneSize(tester);
    final completer = Completer<Either<Failure, List<Book>>>();
    when(
      () => repository.getBooks(
        format: null,
        free: null,
        author: null,
        lang: 'fr',
      ),
    ).thenAnswer((_) => completer.future);

    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    completer.complete(Right([_book('b1', title: 'Grâce et paix')]));
    await tester.pumpAndSettle();
  });

  testWidgets('shows an empty state when no book is available', (
    tester,
  ) async {
    stubBooks(books: <Book>[]);
    await pumpLibrary(tester);

    expect(find.text('Aucun ouvrage disponible.'), findsOneWidget);
  });

  testWidgets('shows an error message with a retry action', (tester) async {
    when(
      () => repository.getBooks(
        format: null,
        free: null,
        author: null,
        lang: 'fr',
      ),
    ).thenAnswer(
      (_) async => const Left(NetworkFailure(message: 'Erreur réseau')),
    );
    await pumpLibrary(tester);

    expect(find.text('Erreur réseau'), findsOneWidget);
    expect(find.text('Réessayer'), findsOneWidget);
  });

  testWidgets('renders books with and without cover, format badge and price', (
    tester,
  ) async {
    stubBooks(
      books: [
        _book(
          'b1',
          title: 'Grâce et paix',
          priceCents: 2200000,
          authorName: 'Jean Martin',
          coverUrl: 'https://example.com/cover.jpg',
        ),
        _book(
          'b2',
          title: 'Louange',
          format: 'ebook',
          isFree: true,
        ),
      ],
    );
    await pumpLibrary(tester);

    expect(find.text('Grâce et paix'), findsOneWidget);
    expect(find.text('Louange'), findsOneWidget);
    expect(find.text('Jean Martin'), findsOneWidget);
    expect(find.text('22 000 XOF'), findsOneWidget);
    expect(find.text('Gratuit'), findsOneWidget);
    expect(find.text('Tous formats'), findsOneWidget);
    expect(find.text('Physique'), findsNWidgets(2));
    expect(find.text('Audio'), findsOneWidget);
  });

  testWidgets('search filters locally without another API call', (
    tester,
  ) async {
    stubBooks(
      books: [
        _book('b1', title: 'Grâce et paix'),
        _book('b2', title: 'Louange'),
      ],
    );
    await pumpLibrary(tester);

    await tester.enterText(find.byType(TextField), 'GRACE');
    await tester.pump();

    expect(find.text('Grâce et paix'), findsOneWidget);
    expect(find.text('Louange'), findsNothing);
    verify(
      () => repository.getBooks(
        format: null,
        free: null,
        author: null,
        lang: 'fr',
      ),
    ).called(1);
  });

  testWidgets('changing format reloads API and keeps the active search', (
    tester,
  ) async {
    stubBooks(
      books: [
        _book('b1', title: 'Grâce papier', format: 'papier'),
        _book('b2', title: 'Autre papier', format: 'papier'),
      ],
    );
    stubBooks(
      format: 'ebook',
      books: [
        _book('b3', title: 'Grâce ebook', format: 'ebook'),
        _book('b4', title: 'Autre ebook', format: 'ebook'),
      ],
    );
    await pumpLibrary(tester);

    await tester.enterText(find.byType(TextField), 'grace');
    await tester.pump();
    expect(find.text('Grâce papier'), findsOneWidget);
    expect(find.text('Autre papier'), findsNothing);

    await tester.tap(find.text('Ebook').first);
    await tester.pumpAndSettle();

    expect(find.text('Grâce ebook'), findsOneWidget);
    expect(find.text('Autre ebook'), findsNothing);
    verify(
      () => repository.getBooks(
        format: 'ebook',
        free: null,
        author: null,
        lang: 'fr',
      ),
    ).called(1);
  });

  testWidgets('clearing the search shows every book of the current format', (
    tester,
  ) async {
    stubBooks(
      books: [
        _book('b1', title: 'Grâce et paix'),
        _book('b2', title: 'Louange'),
      ],
    );
    await pumpLibrary(tester);

    await tester.enterText(find.byType(TextField), 'louange');
    await tester.pump();
    expect(find.text('Louange'), findsOneWidget);
    expect(find.text('Grâce et paix'), findsNothing);

    await tester.tap(find.byTooltip('Effacer'));
    await tester.pumpAndSettle();

    expect(find.text('Louange'), findsOneWidget);
    expect(find.text('Grâce et paix'), findsOneWidget);
    verify(
      () => repository.getBooks(
        format: null,
        free: null,
        author: null,
        lang: 'fr',
      ),
    ).called(1);
  });

  testWidgets('shows no-book-found message when search matches nothing', (
    tester,
  ) async {
    stubBooks(
      books: [_book('b1', title: 'Grâce et paix')],
    );
    await pumpLibrary(tester);

    await tester.enterText(find.byType(TextField), 'introuvable');
    await tester.pump();

    expect(find.text('Aucun ouvrage trouvé.'), findsOneWidget);
  });

  testWidgets('tapping a book opens the detail screen', (tester) async {
    final book = _book('grace-paix', title: 'Grâce et paix');
    stubBooks(books: [book]);
    when(() => getBookUsecase(any())).thenAnswer((_) async => Right(book));

    await pumpLibrary(tester);

    await tester.tap(find.text('Grâce et paix'));
    await tester.pumpAndSettle();

    expect(find.byType(BookDetailScreen), findsOneWidget);
  });
}
