import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_popular_contents_usecase.dart';

sealed class PopularContentEvent {
  const PopularContentEvent();
}

class FetchPopularContentEvent extends PopularContentEvent {
  const FetchPopularContentEvent();
}

@injectable
class PopularContentBloc
    extends Bloc<PopularContentEvent, ApiState<PageContent>> {
  PopularContentBloc({required this.getPopularContentsUsecase})
    : super(const ApiState.initial()) {
    on<FetchPopularContentEvent>(_onPopularContentsLoaded);
  }

  final GetPopularContentsUsecase getPopularContentsUsecase;

  Future<void> _onPopularContentsLoaded(
    FetchPopularContentEvent event,
    Emitter<ApiState<PageContent>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getPopularContentsUsecase.call(null);
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (contents) => emit(ApiState.success(contents)),
    );
  }
}
