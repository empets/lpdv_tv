import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_emissions_usecase.dart';

sealed class EmissionsEvent {
  const EmissionsEvent();
}

class FetchEmissionsEvent extends EmissionsEvent {
  const FetchEmissionsEvent();
}

@injectable
class EmissionsBloc extends Bloc<EmissionsEvent, ApiState<List<Emission>>> {
  EmissionsBloc({required this.getEmissionsUsecase})
    : super(const ApiState.initial()) {
    on<FetchEmissionsEvent>(_onFetch);
  }

  final GetEmissionsUsecase getEmissionsUsecase;

  Future<void> _onFetch(
    FetchEmissionsEvent event,
    Emitter<ApiState<List<Emission>>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getEmissionsUsecase.call(null);
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (emissions) => emit(ApiState.success(emissions)),
    );
  }
}
