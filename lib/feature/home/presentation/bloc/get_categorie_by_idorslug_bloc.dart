import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_categorie_content_by_idorslug_usecase.dart';
import 'event/categorie_event.dart';

@injectable
class GetCategoriContentByIdOrSlugBloc
    extends Bloc<CategorieContentEvent, ApiState<Content>> {
  GetCategoriContentByIdOrSlugBloc({
    required this.getCategoriesContentsByIdSlugUsecase,
  }) : super(const ApiState.initial()) {
    on<FetchContentCategorieContentEvent>(_onContentsLoaded);
  }

  final GetCategoriesContentsByIdSlugUsecase
  getCategoriesContentsByIdSlugUsecase;

  Future<void> _onContentsLoaded(
    CategorieContentEvent event,
    Emitter<ApiState<Content>> emit,
  ) async {
    switch (event) {
      case FetchContentCategorieContentEvent(idOrSlug: final idOrSlug):
        if (idOrSlug != null) {
          emit(ApiState<Content>.load());
          final result = await getCategoriesContentsByIdSlugUsecase.call(
            idOrSlug,
          );

          result.fold(
            (failure) => emit(ApiState<Content>.failed(failure.message)),
            (contents) => emit(ApiState<Content>.success(contents)),
          );
        }
    }
  }
}
