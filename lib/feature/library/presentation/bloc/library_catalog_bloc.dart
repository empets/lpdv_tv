import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_books_usecase.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_shelf_usecase.dart';

sealed class LibraryCatalogEvent {
  const LibraryCatalogEvent();
}

class FetchBooksEvent extends LibraryCatalogEvent {
  const FetchBooksEvent({this.format, this.free, this.author, this.lang});

  final String? format;
  final bool? free;
  final String? author;
  final String? lang;
}

class FetchShelfEvent extends LibraryCatalogEvent {
  const FetchShelfEvent({this.lang});

  final String? lang;
}

@injectable
class LibraryCatalogBloc
    extends Bloc<LibraryCatalogEvent, ApiState<List<Book>>> {
  LibraryCatalogBloc({
    required this.getBooksUsecase,
    required this.getShelfUsecase,
  }) : super(const ApiState.initial()) {
    on<FetchBooksEvent>(_onBooksLoaded);
    on<FetchShelfEvent>(_onShelfLoaded);
  }

  final GetBooksUsecase getBooksUsecase;
  final GetShelfUsecase getShelfUsecase;

  Future<void> _onBooksLoaded(
    FetchBooksEvent event,
    Emitter<ApiState<List<Book>>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getBooksUsecase.call(
      GetBooksParams(
        format: event.format,
        free: event.free,
        author: event.author,
        lang: event.lang,
      ),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (books) => emit(ApiState.success(books)),
    );
  }

  Future<void> _onShelfLoaded(
    FetchShelfEvent event,
    Emitter<ApiState<List<Book>>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getShelfUsecase.call(GetShelfParams(lang: event.lang));
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (books) => emit(ApiState.success(books)),
    );
  }
}
