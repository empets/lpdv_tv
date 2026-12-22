import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_books_usecase.dart';
import 'package:lpdv_tv/feature/library/presentation/bloc/library_browse_event.dart';

@injectable
class LibraryBrowseBloc extends Bloc<LibraryBrowseEvent, ApiState<List<Book>>> {
  LibraryBrowseBloc({required this.getBooksUsecase})
    : super(const ApiState.initial()) {
    on<FetchLibraryBooksEvent>(_onFetch);
    on<ChangeLibraryFormatEvent>(_onChangeFormat);
    on<ChangeLibrarySearchEvent>(_onChangeSearch);
  }

  final GetBooksUsecase getBooksUsecase;

  String? _format;
  String _query = '';
  List<Book> _allBooks = const [];
  bool _loaded = false;

  String? get currentFormat => _format;
  String get currentQuery => _query;

  Future<void> _onFetch(
    FetchLibraryBooksEvent event,
    Emitter<ApiState<List<Book>>> emit,
  ) async {
    _format = event.format;
    await _loadBooks(emit);
  }

  Future<void> _onChangeFormat(
    ChangeLibraryFormatEvent event,
    Emitter<ApiState<List<Book>>> emit,
  ) async {
    _format = event.format;
    await _loadBooks(emit);
  }

  Future<void> _onChangeSearch(
    ChangeLibrarySearchEvent event,
    Emitter<ApiState<List<Book>>> emit,
  ) async {
    _query = event.query;
    if (!_loaded) return;
    emit(ApiState.success(_applySearch(_allBooks)));
  }

  Future<void> _loadBooks(Emitter<ApiState<List<Book>>> emit) async {
    emit(const ApiState.load());
    final result = await getBooksUsecase(
      GetBooksParams(format: _format, lang: 'fr'),
    );
    result.fold(
      (failure) {
        _loaded = false;
        emit(ApiState.failed(failure.message));
      },
      (books) {
        _allBooks = books;
        _loaded = true;
        emit(ApiState.success(_applySearch(_allBooks)));
      },
    );
  }

  List<Book> _applySearch(List<Book> books) {
    final needle = _normalize(_query.trim());
    if (needle.isEmpty) return List<Book>.from(books);
    return books.where((book) {
      final haystack = [
        book.title,
        book.description ?? '',
        book.author?.name ?? '',
        book.category ?? '',
      ].map(_normalize).join(' ');
      return haystack.contains(needle);
    }).toList();
  }

  String _normalize(String value) {
    var result = value.toLowerCase();
    const replacements = <String, String>{
      'à': 'a',
      'â': 'a',
      'ä': 'a',
      'á': 'a',
      'ã': 'a',
      'å': 'a',
      'é': 'e',
      'è': 'e',
      'ê': 'e',
      'ë': 'e',
      'î': 'i',
      'ï': 'i',
      'í': 'i',
      'ì': 'i',
      'ô': 'o',
      'ö': 'o',
      'ó': 'o',
      'ò': 'o',
      'õ': 'o',
      'ù': 'u',
      'û': 'u',
      'ü': 'u',
      'ú': 'u',
      'ç': 'c',
      'ñ': 'n',
      'ÿ': 'y',
      'œ': 'oe',
      'æ': 'ae',
    };
    replacements.forEach((key, replacement) {
      result = result.replaceAll(key, replacement);
    });
    return result;
  }
}
