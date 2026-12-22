import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/usecase/get_intervenant_usecase.dart';

sealed class IntervenantDetailEvent {
  const IntervenantDetailEvent();
}

class FetchIntervenantDetailEvent extends IntervenantDetailEvent {
  const FetchIntervenantDetailEvent(this.idOrSlug);

  final String idOrSlug;
}

@injectable
class IntervenantDetailBloc
    extends Bloc<IntervenantDetailEvent, ApiState<Intervenant>> {
  IntervenantDetailBloc({required this.getIntervenantUsecase})
    : super(const ApiState.initial()) {
    on<FetchIntervenantDetailEvent>(_onFetch);
  }

  final GetIntervenantUsecase getIntervenantUsecase;

  Future<void> _onFetch(
    FetchIntervenantDetailEvent event,
    Emitter<ApiState<Intervenant>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getIntervenantUsecase(
      GetIntervenantParams(idOrSlug: event.idOrSlug, lang: 'fr'),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (intervenant) => emit(ApiState.success(intervenant)),
    );
  }
}
