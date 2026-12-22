import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/search_result.dart';
import 'package:lpdv_tv/feature/contents/domaine/usecase/search_contents_usecase.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/content_search_event.dart';

@injectable
class ContentSearchBloc
    extends Bloc<ContentSearchEvent, ApiState<SearchResult>> {
  ContentSearchBloc({required this.searchContentsUsecase})
    : super(const ApiState.initial()) {
    on<SearchContentsEvent>(_onSearch);
    on<ChangeSearchTypeEvent>(_onChangeType);
    on<ChangeSearchPageEvent>(_onChangePage);
  }

  final SearchContentsUsecase searchContentsUsecase;

  String _query = '';
  String? _type;
  int _page = 1;

  String get currentQuery => _query;
  String? get currentType => _type;
  int get currentPage => _page;

  Future<void> _onSearch(
    SearchContentsEvent event,
    Emitter<ApiState<SearchResult>> emit,
  ) async {
    _query = event.query.trim();
    _type = event.type;
    _page = event.page;
    await _load(emit);
  }

  Future<void> _onChangeType(
    ChangeSearchTypeEvent event,
    Emitter<ApiState<SearchResult>> emit,
  ) async {
    _type = event.type;
    _page = 1;
    await _load(emit);
  }

  Future<void> _onChangePage(
    ChangeSearchPageEvent event,
    Emitter<ApiState<SearchResult>> emit,
  ) async {
    if (_query.isEmpty) return;
    final state = this.state;
    if (state is SuccessState<SearchResult>) {
      final meta = state.data.meta;
      final totalPages = meta.perPage <= 0
          ? 1
          : (meta.total / meta.perPage).ceil();
      final maxPage = totalPages < 1 ? 1 : totalPages;
      if (event.page < 1 || event.page > maxPage) return;
    } else if (event.page < 1) {
      return;
    }
    _page = event.page;
    await _load(emit);
  }

  Future<void> _load(Emitter<ApiState<SearchResult>> emit) async {
    if (_query.isEmpty) {
      emit(const ApiState.initial());
      return;
    }
    emit(const ApiState.load());
    final result = await searchContentsUsecase(
      SearchContentsQuery(query: _query, type: _type, page: _page),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (data) => emit(ApiState.success(data)),
    );
  }
}
