import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

import 'package:lpdv_tv/feature/home/domaine/usecase/authen_register_usecase.dart';
import 'event/categorie_event.dart';

@injectable
class CategoriContentBloc
    extends Bloc<CategorieContentEvent, ApiState<PageContent>> {
  CategoriContentBloc({required this.getCategoriesContentsUsecase})
    : super(const ApiState.initial()) {
    on<FetchContentCategorieContentEvent>(_onContentsLoaded);
  }

  final GetCategoriesContentsUsecase getCategoriesContentsUsecase;

  Future<void> _onContentsLoaded(
    CategorieContentEvent event,
    Emitter<ApiState<PageContent>> emit,
  ) async {
    switch (event) {
      case FetchContentCategorieContentEvent():
        emit(ApiState<PageContent>.load());
        final result = await getCategoriesContentsUsecase.call(event);

        result.fold(
          (failure) => emit(ApiState<PageContent>.failed(failure.message)),
          (contents) => emit(ApiState<PageContent>.success(contents)),
        );
    }
  }
}
