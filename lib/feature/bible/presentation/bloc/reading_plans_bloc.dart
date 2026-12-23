import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_summary.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_reading_plans_usecase.dart';

sealed class ReadingPlansEvent {
  const ReadingPlansEvent();
}

class FetchReadingPlansEvent extends ReadingPlansEvent {
  const FetchReadingPlansEvent();
}

class RefreshReadingPlansEvent extends ReadingPlansEvent {
  const RefreshReadingPlansEvent();
}

@injectable
class ReadingPlansBloc
    extends Bloc<ReadingPlansEvent, ApiState<List<ReadingPlanSummary>>> {
  ReadingPlansBloc({required this.getReadingPlansUsecase})
    : super(const ApiState.initial()) {
    on<FetchReadingPlansEvent>(_onFetch);
    on<RefreshReadingPlansEvent>(_onRefresh);
  }

  final GetReadingPlansUsecase getReadingPlansUsecase;

  Future<void> _onFetch(
    FetchReadingPlansEvent event,
    Emitter<ApiState<List<ReadingPlanSummary>>> emit,
  ) async {
    await _load(emit);
  }

  Future<void> _onRefresh(
    RefreshReadingPlansEvent event,
    Emitter<ApiState<List<ReadingPlanSummary>>> emit,
  ) async {
    await _load(emit);
  }

  Future<void> _load(Emitter<ApiState<List<ReadingPlanSummary>>> emit) async {
    emit(const ApiState.load());
    final result = await getReadingPlansUsecase(EmptyRequest());
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (plans) => emit(ApiState.success(plans)),
    );
  }
}
