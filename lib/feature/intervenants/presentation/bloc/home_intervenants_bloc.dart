import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/usecase/get_intervenants_usecase.dart';

sealed class HomeIntervenantsEvent {
  const HomeIntervenantsEvent();
}

class FetchIntervenantsEvent extends HomeIntervenantsEvent {
  const FetchIntervenantsEvent();
}

@injectable
class HomeIntervenantsBloc
    extends Bloc<HomeIntervenantsEvent, ApiState<List<Intervenant>>> {
  HomeIntervenantsBloc({required this.getIntervenantsUsecase})
    : super(const ApiState.initial()) {
    on<FetchIntervenantsEvent>(_onFetch);
  }

  final GetIntervenantsUsecase getIntervenantsUsecase;

  Future<void> _onFetch(
    FetchIntervenantsEvent event,
    Emitter<ApiState<List<Intervenant>>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getIntervenantsUsecase(
      const GetIntervenantsParams(lang: 'fr'),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (intervenants) => emit(ApiState.success(intervenants)),
    );
  }
}
