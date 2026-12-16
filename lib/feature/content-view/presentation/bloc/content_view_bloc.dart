import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/feature/content-view/domaine/usecase/record_content_view_usecase.dart';
import 'content_view_event.dart';
import 'content_view_state.dart';

/// Gère l'enregistrement de la vue d'un contenu via `POST /analytics/view`.
@injectable
class ContentViewBloc
    extends Bloc<ContentViewEvent, ContentViewState> {
  ContentViewBloc({required this.recordContentViewUsecase})
      : super(ContentViewLoading()) {
    on<RecordContentViewEvent>(_onRecordView);
  }

  final RecordContentViewUsecase recordContentViewUsecase;

  Future<void> _onRecordView(
    RecordContentViewEvent event,
    Emitter<ContentViewState> emit,
  ) async {
    final result = await recordContentViewUsecase.call(event.contentId);

    result.fold(
      (failure) => emit(ContentViewError(failure.message ?? '')),
      (viewed) => emit(const ContentViewRecorded()),
    );
  }
}
