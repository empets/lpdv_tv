import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_book_usecase.dart';

sealed class BookDetailEvent {
  const BookDetailEvent();
}

class FetchBookDetailEvent extends BookDetailEvent {
  const FetchBookDetailEvent(this.idOrSlug);

  final String idOrSlug;
}

@injectable
class BookDetailBloc extends Bloc<BookDetailEvent, ApiState<Book>> {
  BookDetailBloc({required this.getBookUsecase})
    : super(const ApiState.initial()) {
    on<FetchBookDetailEvent>(_onBookLoaded);
  }

  final GetBookUsecase getBookUsecase;

  Future<void> _onBookLoaded(
    FetchBookDetailEvent event,
    Emitter<ApiState<Book>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getBookUsecase.call(
      GetBookParams(idOrSlug: event.idOrSlug),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (book) => emit(ApiState.success(book)),
    );
  }
}
