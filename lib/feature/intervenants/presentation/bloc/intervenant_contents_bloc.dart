import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/contents/domaine/usecase/get_contents_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

sealed class IntervenantContentsEvent {
  const IntervenantContentsEvent();
}

class FetchIntervenantContentsEvent extends IntervenantContentsEvent {
  const FetchIntervenantContentsEvent(this.intervenantId);

  final String intervenantId;
}

@injectable
class IntervenantContentsBloc
    extends Bloc<IntervenantContentsEvent, ApiState<List<Content>>> {
  IntervenantContentsBloc({required this.getContentsUsecase})
    : super(const ApiState.initial()) {
    on<FetchIntervenantContentsEvent>(_onFetch);
  }

  final GetContentsUsecase getContentsUsecase;

  Future<void> _onFetch(
    FetchIntervenantContentsEvent event,
    Emitter<ApiState<List<Content>>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getContentsUsecase(
      ContentsQuery(intervenantId: event.intervenantId, lang: 'fr'),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (page) => emit(ApiState.success(page.data)),
    );
  }
}
