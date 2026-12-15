import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/signed_download.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_book_download_usecase.dart';

sealed class BookDownloadEvent {
  const BookDownloadEvent();
}

class RequestBookDownloadEvent extends BookDownloadEvent {
  const RequestBookDownloadEvent(this.id, {this.kind});

  final String id;
  final String? kind;
}

class ResetBookDownloadEvent extends BookDownloadEvent {
  const ResetBookDownloadEvent();
}

@injectable
class BookDownloadBloc
    extends Bloc<BookDownloadEvent, ApiState<SignedDownload>> {
  BookDownloadBloc({required this.getBookDownloadUsecase})
    : super(const ApiState.initial()) {
    on<RequestBookDownloadEvent>(_onDownloadRequested);
    on<ResetBookDownloadEvent>((_, emit) => emit(const ApiState.initial()));
  }

  final GetBookDownloadUsecase getBookDownloadUsecase;

  Future<void> _onDownloadRequested(
    RequestBookDownloadEvent event,
    Emitter<ApiState<SignedDownload>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getBookDownloadUsecase.call(
      GetBookDownloadParams(id: event.id, kind: event.kind),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (download) => emit(ApiState.success(download)),
    );
  }
}
