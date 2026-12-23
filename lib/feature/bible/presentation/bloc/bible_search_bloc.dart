import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/search_bible_verses_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_search_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_search_state.dart';

@injectable
class BibleSearchBloc extends Bloc<BibleSearchEvent, BibleSearchState> {
  BibleSearchBloc({required this.searchBibleVersesUsecase})
    : super(BibleSearchState()) {
    on<SubmitBibleSearchEvent>(_onSubmit);
    on<LoadMoreBibleSearchEvent>(_onLoadMore);
    on<RetryBibleSearchEvent>(_onRetry);
  }

  final SearchBibleVersesUsecase searchBibleVersesUsecase;

  String? _translation;

  Future<void> _onSubmit(
    SubmitBibleSearchEvent event,
    Emitter<BibleSearchState> emit,
  ) async {
    final query = event.query.trim();
    _translation = event.translation;
    if (query.isEmpty) {
      emit(
        state.copyWith(
          query: '',
          results: const ApiState.initial(),
          total: 0,
          page: 0,
          isLoadingMore: false,
          loadMoreError: null,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        query: query,
        results: const ApiState.load(),
        total: 0,
        page: 1,
        isLoadingMore: false,
        loadMoreError: null,
      ),
    );
    await _searchPage(emit, query, 1, replace: true);
  }

  Future<void> _onLoadMore(
    LoadMoreBibleSearchEvent event,
    Emitter<BibleSearchState> emit,
  ) async {
    final results = state.results;
    if (state.query.isEmpty ||
        state.isLoadingMore ||
        results is! SuccessState<List<BibleVerse>>) {
      return;
    }
    if (results.data.length >= state.total) return;
    final nextPage = state.page + 1;
    emit(state.copyWith(isLoadingMore: true, loadMoreError: null));
    await _searchPage(emit, state.query, nextPage, replace: false);
  }

  Future<void> _onRetry(
    RetryBibleSearchEvent event,
    Emitter<BibleSearchState> emit,
  ) async {
    if (state.query.isEmpty) return;
    if (state.results is FailedState<List<BibleVerse>>) {
      emit(
        state.copyWith(
          results: const ApiState.load(),
          page: 1,
          loadMoreError: null,
        ),
      );
      await _searchPage(emit, state.query, 1, replace: true);
      return;
    }
    emit(state.copyWith(isLoadingMore: true, loadMoreError: null));
    await _searchPage(emit, state.query, state.page + 1, replace: false);
  }

  Future<void> _searchPage(
    Emitter<BibleSearchState> emit,
    String query,
    int page, {
    required bool replace,
  }) async {
    final result = await searchBibleVersesUsecase(
      SearchBibleVersesParams(
        query: query,
        translation: _translation,
        page: page,
        lang: 'fr',
      ),
    );
    result.fold(
      (failure) {
        if (replace) {
          emit(
            state.copyWith(
              results: ApiState.failed(failure.message),
              total: 0,
              page: 0,
              isLoadingMore: false,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            isLoadingMore: false,
            loadMoreError: failure.message,
          ),
        );
      },
      (pageResult) {
        if (replace) {
          emit(
            state.copyWith(
              results: ApiState.success(pageResult.verses),
              total: pageResult.total,
              page: page,
              isLoadingMore: false,
              loadMoreError: null,
            ),
          );
          return;
        }
        final current = state.results;
        final existing = current is SuccessState<List<BibleVerse>>
            ? current.data
            : const <BibleVerse>[];
        emit(
          state.copyWith(
            results: ApiState.success([...existing, ...pageResult.verses]),
            total: pageResult.total,
            page: page,
            isLoadingMore: false,
            loadMoreError: null,
          ),
        );
      },
    );
  }
}
