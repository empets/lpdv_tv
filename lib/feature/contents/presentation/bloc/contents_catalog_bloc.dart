import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/contents/domaine/usecase/get_contents_usecase.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/contents_catalog_event.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

@injectable
class ContentsCatalogBloc
    extends Bloc<ContentsCatalogEvent, ApiState<PageContent>> {
  ContentsCatalogBloc({required this.getContentsUsecase})
    : super(const ApiState.initial()) {
    on<FetchContentsEvent>(_onFetch);
    on<ChangeContentsTypeEvent>(_onChangeType);
    on<ChangeContentsSortEvent>(_onChangeSort);
    on<ChangeContentsPageEvent>(_onChangePage);
  }

  final GetContentsUsecase getContentsUsecase;

  String? _type;
  String? _sort;
  int _page = 1;

  String? get currentType => _type;
  String? get currentSort => _sort;
  int get currentPage => _page;

  Future<void> _onFetch(
    FetchContentsEvent event,
    Emitter<ApiState<PageContent>> emit,
  ) async {
    _type = event.type;
    _sort = event.sort;
    _page = event.page;
    await _load(emit);
  }

  Future<void> _onChangeType(
    ChangeContentsTypeEvent event,
    Emitter<ApiState<PageContent>> emit,
  ) async {
    _type = event.type;
    _page = 1;
    await _load(emit);
  }

  Future<void> _onChangeSort(
    ChangeContentsSortEvent event,
    Emitter<ApiState<PageContent>> emit,
  ) async {
    _sort = event.sort;
    _page = 1;
    await _load(emit);
  }

  Future<void> _onChangePage(
    ChangeContentsPageEvent event,
    Emitter<ApiState<PageContent>> emit,
  ) async {
    final state = this.state;
    if (state is SuccessState<PageContent>) {
      final lastPage = state.data.meta.lastPage;
      if (event.page < 1 || event.page > lastPage) return;
    } else if (event.page < 1) {
      return;
    }
    _page = event.page;
    await _load(emit);
  }

  Future<void> _load(Emitter<ApiState<PageContent>> emit) async {
    emit(const ApiState.load());
    final result = await getContentsUsecase(
      ContentsQuery(type: _type, sort: _sort, page: _page),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (data) => emit(ApiState.success(data)),
    );
  }
}
