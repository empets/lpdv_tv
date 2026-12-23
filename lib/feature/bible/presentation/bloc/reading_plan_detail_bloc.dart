import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_detail.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_progress.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_reading_plan_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/mark_reading_plan_day_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/start_reading_plan_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plan_detail_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plan_detail_state.dart';

@injectable
class ReadingPlanDetailBloc
    extends Bloc<ReadingPlanDetailEvent, ReadingPlanDetailState> {
  ReadingPlanDetailBloc({
    required this.getReadingPlanUsecase,
    required this.startReadingPlanUsecase,
    required this.markReadingPlanDayUsecase,
  }) : super(ReadingPlanDetailState()) {
    on<FetchReadingPlanEvent>(_onFetch);
    on<StartReadingPlanEvent>(_onStart);
    on<MarkReadingPlanDayEvent>(_onMarkDay);
  }

  final GetReadingPlanUsecase getReadingPlanUsecase;
  final StartReadingPlanUsecase startReadingPlanUsecase;
  final MarkReadingPlanDayUsecase markReadingPlanDayUsecase;

  Future<void> _onFetch(
    FetchReadingPlanEvent event,
    Emitter<ReadingPlanDetailState> emit,
  ) async {
    emit(
      state.copyWith(
        detail: const ApiState.load(),
        actionError: null,
      ),
    );
    final result = await getReadingPlanUsecase(
      GetReadingPlanParams(slug: event.slug),
    );
    result.fold(
      (failure) => emit(state.copyWith(detail: ApiState.failed(failure.message))),
      (detail) => emit(state.copyWith(detail: ApiState.success(detail))),
    );
  }

  Future<void> _onStart(
    StartReadingPlanEvent event,
    Emitter<ReadingPlanDetailState> emit,
  ) async {
    if (state.isStarting) return;
    emit(state.copyWith(isStarting: true, actionError: null));
    final result = await startReadingPlanUsecase(
      StartReadingPlanParams(slug: event.slug),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isStarting: false,
            actionError: failure.message,
          ),
        );
      },
      (progress) {
        emit(
          state.copyWith(
            isStarting: false,
            detail: _withProgress(state.detail, progress),
          ),
        );
      },
    );
  }

  Future<void> _onMarkDay(
    MarkReadingPlanDayEvent event,
    Emitter<ReadingPlanDetailState> emit,
  ) async {
    final detailState = state.detail;
    if (detailState is! SuccessState<ReadingPlanDetail>) return;
    if (state.pendingDays.contains(event.dayNumber)) return;
    final progress = detailState.data.userProgress;
    if (progress == null) return;
    if (progress.completedDays.contains(event.dayNumber)) return;

    emit(
      state.copyWith(
        pendingDays: {...state.pendingDays, event.dayNumber},
        actionError: null,
      ),
    );

    final result = await markReadingPlanDayUsecase(
      MarkReadingPlanDayParams(
        slug: event.slug,
        day: event.dayNumber,
      ),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            pendingDays: {...state.pendingDays}..remove(event.dayNumber),
            actionError: failure.message,
          ),
        );
      },
      (newProgress) {
        emit(
          state.copyWith(
            pendingDays: {...state.pendingDays}..remove(event.dayNumber),
            detail: _withProgress(state.detail, newProgress),
          ),
        );
      },
    );
  }

  ApiState<ReadingPlanDetail> _withProgress(
    ApiState<ReadingPlanDetail> current,
    ReadingPlanProgress progress,
  ) {
    if (current is SuccessState<ReadingPlanDetail>) {
      return ApiState.success(current.data.copyWith(userProgress: progress));
    }
    return current;
  }
}
