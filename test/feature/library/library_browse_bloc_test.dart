import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/repository/library_repository.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_books_usecase.dart';
import 'package:lpdv_tv/feature/library/presentation/bloc/library_browse_bloc.dart';
import 'package:lpdv_tv/feature/library/presentation/bloc/library_browse_event.dart';
import 'package:mocktail/mocktail.dart';

class _MockLibraryRepository extends Mock implements LibraryRepository {}

Book _book(
  String id, {
  required String title,
  String format = 'papier',
  String? description,
  String? authorName,
  String? category,
}) => Book(
  id: id,
  slug: id,
  title: title,
  format: format,
  description: description,
  author: authorName == null
      ? null
      : BookAuthor(id: 'author-1', name: authorName, slug: 'author-1'),
  category: category,
);

void main() {
  late _MockLibraryRepository repository;

  setUp(() => repository = _MockLibraryRepository());

  LibraryBrowseBloc createBloc() =>
      LibraryBrowseBloc(getBooksUsecase: GetBooksUsecase(repository));

  blocTest<LibraryBrowseBloc, ApiState<List<Book>>>(
    'loads every book with lang fr',
    build: () {
      when(
        () => repository.getBooks(
          format: null,
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right([
          _book('b1', title: 'Grâce et paix'),
          _book('b2', title: 'Louange'),
        ]),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const FetchLibraryBooksEvent()),
    expect: () => [
      isA<LoadState<List<Book>>>(),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data.map((book) => book.title).toList(),
        'titles',
        ['Grâce et paix', 'Louange'],
      ),
    ],
    verify: (_) {
      verify(
        () => repository.getBooks(
          format: null,
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).called(1);
    },
  );

  blocTest<LibraryBrowseBloc, ApiState<List<Book>>>(
    'change format reloads books filtered by format',
    build: () {
      when(
        () => repository.getBooks(
          format: 'ebook',
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right([
          _book('b1', title: "BRIT - L'ALLIANCE", format: 'ebook'),
        ]),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const ChangeLibraryFormatEvent('ebook')),
    expect: () => [
      isA<LoadState<List<Book>>>(),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data.single.format,
        'format',
        'ebook',
      ),
    ],
    verify: (bloc) {
      expect(bloc.currentFormat, 'ebook');
      verify(
        () => repository.getBooks(
          format: 'ebook',
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).called(1);
    },
  );

  blocTest<LibraryBrowseBloc, ApiState<List<Book>>>(
    'search filters locally ignoring case and accents without another API call',
    build: () {
      when(
        () => repository.getBooks(
          format: null,
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right([
          _book('b1', title: 'Grâce et paix'),
          _book('b2', title: 'Louange'),
          _book('b3', title: 'Étude', description: 'Un ouvrage sur la foi'),
        ]),
      );
      return createBloc();
    },
    act: (bloc) {
      bloc.add(const FetchLibraryBooksEvent());
      bloc.add(const ChangeLibrarySearchEvent('GRACE'));
    },
    expect: () => [
      isA<LoadState<List<Book>>>(),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data.length,
        'count',
        3,
      ),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data.map((book) => book.title).toList(),
        'titles',
        ['Grâce et paix'],
      ),
    ],
    verify: (bloc) {
      expect(bloc.currentQuery, 'GRACE');
      verify(
        () => repository.getBooks(
          format: null,
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).called(1);
    },
  );

  blocTest<LibraryBrowseBloc, ApiState<List<Book>>>(
    'search matches description, author and category',
    build: () {
      when(
        () => repository.getBooks(
          format: null,
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right([
          _book('b1', title: 'Livre un', description: 'Sur la foi'),
          _book('b2', title: 'Livre deux', authorName: 'Jean Martin'),
          _book('b3', title: 'Livre trois', category: 'étude'),
        ]),
      );
      return createBloc();
    },
    act: (bloc) {
      bloc.add(const FetchLibraryBooksEvent());
      bloc.add(const ChangeLibrarySearchEvent('martin'));
      bloc.add(const ChangeLibrarySearchEvent('etude'));
      bloc.add(const ChangeLibrarySearchEvent('foi'));
    },
    expect: () => [
      isA<LoadState<List<Book>>>(),
      isA<SuccessState<List<Book>>>(),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data.single.id,
        'author match',
        'b2',
      ),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data.single.id,
        'category match',
        'b3',
      ),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data.single.id,
        'description match',
        'b1',
      ),
    ],
  );

  blocTest<LibraryBrowseBloc, ApiState<List<Book>>>(
    'keeps the current query when the format changes',
    build: () {
      when(
        () => repository.getBooks(
          format: 'ebook',
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right([
          _book('b1', title: 'Grâce ebook', format: 'ebook'),
          _book('b2', title: 'Autre ebook', format: 'ebook'),
        ]),
      );
      return createBloc();
    },
    act: (bloc) {
      bloc.add(const ChangeLibrarySearchEvent('grace'));
      bloc.add(const ChangeLibraryFormatEvent('ebook'));
    },
    expect: () => [
      isA<LoadState<List<Book>>>(),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data.map((book) => book.title).toList(),
        'filtered titles',
        ['Grâce ebook'],
      ),
    ],
    verify: (_) {
      verify(
        () => repository.getBooks(
          format: 'ebook',
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).called(1);
    },
  );

  blocTest<LibraryBrowseBloc, ApiState<List<Book>>>(
    'clearing the search shows every book of the current format',
    build: () {
      when(
        () => repository.getBooks(
          format: 'papier',
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right([
          _book('b1', title: 'Grâce papier', format: 'papier'),
          _book('b2', title: 'Autre papier', format: 'papier'),
        ]),
      );
      return createBloc();
    },
    act: (bloc) {
      bloc.add(const ChangeLibraryFormatEvent('papier'));
      bloc.add(const ChangeLibrarySearchEvent('introuvable'));
      bloc.add(const ChangeLibrarySearchEvent(''));
    },
    expect: () => [
      isA<LoadState<List<Book>>>(),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data.length,
        'loaded count',
        2,
      ),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data,
        'empty search',
        isEmpty,
      ),
      isA<SuccessState<List<Book>>>().having(
        (state) => state.data.length,
        'cleared count',
        2,
      ),
    ],
  );

  blocTest<LibraryBrowseBloc, ApiState<List<Book>>>(
    'ignores search changes before the catalogue is loaded',
    build: () => createBloc(),
    act: (bloc) => bloc.add(const ChangeLibrarySearchEvent('grace')),
    expect: () => <ApiState<List<Book>>>[],
    verify: (_) => verifyNever(
      () => repository.getBooks(
        format: null,
        free: null,
        author: null,
        lang: 'fr',
      ),
    ),
  );

  blocTest<LibraryBrowseBloc, ApiState<List<Book>>>(
    'reports a load failure',
    build: () {
      when(
        () => repository.getBooks(
          format: null,
          free: null,
          author: null,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Réseau indisponible')),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const FetchLibraryBooksEvent()),
    expect: () => [
      isA<LoadState<List<Book>>>(),
      isA<FailedState<List<Book>>>().having(
        (state) => state.message,
        'message',
        'Réseau indisponible',
      ),
    ],
  );
}
