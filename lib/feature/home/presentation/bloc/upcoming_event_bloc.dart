import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/event.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_upcoming_events_usecase.dart';

sealed class UpcomingEventEvent {
  const UpcomingEventEvent();
}

class FetchUpcomingEventsEvent extends UpcomingEventEvent {
  const FetchUpcomingEventsEvent();
}

@injectable
class UpcomingEventBloc
    extends Bloc<UpcomingEventEvent, ApiState<List<Event>>> {
  UpcomingEventBloc({required this.getUpcomingEventsUsecase})
    : super(const ApiState.initial()) {
    on<FetchUpcomingEventsEvent>(_onUpcomingEventsLoaded);
  }

  final GetUpcomingEventsUsecase getUpcomingEventsUsecase;

  Future<void> _onUpcomingEventsLoaded(
    FetchUpcomingEventsEvent event,
    Emitter<ApiState<List<Event>>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getUpcomingEventsUsecase.call(null);
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (events) => emit(ApiState.success(events)),
    );
  }
}
