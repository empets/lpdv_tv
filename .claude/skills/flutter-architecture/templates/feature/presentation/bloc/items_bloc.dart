import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:{{package}}/feature/{{feature}}/domaine/usecase/get_items_usecase.dart';

import 'items_event.dart';
import 'items_state.dart';

@injectable
class ItemsBloc extends Bloc<ItemsEvent, ItemsState> {
  ItemsBloc({required this.getItems}) : super(const ItemsState()) {
    on<ItemsLoadRequested>(_onLoadRequested);
    on<ItemsNextPageRequested>(_onNextPageRequested);
  }

  final GetItemsUsecase getItems;

  Future<void> _onLoadRequested(
    ItemsLoadRequested event,
    Emitter<ItemsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await getItems(const GetItemsParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          isLoading: false,
          error: failure.message ?? 'Impossible de charger les elements.',
        ),
      ),
      (items) => emit(
        state.copyWith(
          items: items,
          page: 1,
          isLoading: false,
          clearError: true,
        ),
      ),
    );
  }

  Future<void> _onNextPageRequested(
    ItemsNextPageRequested event,
    Emitter<ItemsState> emit,
  ) async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;
    emit(state.copyWith(isLoadingMore: true, clearError: true));
    final result = await getItems(
      GetItemsParams(page: state.page + 1, perPage: state.perPage),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          isLoadingMore: false,
          error: failure.message ?? 'Impossible de charger les elements.',
        ),
      ),
      (items) => emit(
        state.copyWith(
          items: [...state.items, ...items],
          page: state.page + 1,
          isLoadingMore: false,
          clearError: true,
        ),
      ),
    );
  }
}
