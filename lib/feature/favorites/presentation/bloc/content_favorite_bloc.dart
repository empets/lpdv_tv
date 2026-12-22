import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/feature/favorites/domaine/usecase/content_favorite_usecases.dart';

sealed class ContentFavoriteEvent {
  const ContentFavoriteEvent();
}

class LoadContentFavoriteEvent extends ContentFavoriteEvent {
  const LoadContentFavoriteEvent(this.contentId);

  final String contentId;
}

class ToggleContentFavoriteEvent extends ContentFavoriteEvent {
  const ToggleContentFavoriteEvent(this.contentId);

  final String contentId;
}

class ContentFavoriteState extends Equatable {
  const ContentFavoriteState({
    this.isLoading = false,
    this.isFavorite = false,
    this.isUpdating = false,
    this.error,
  });

  final bool isLoading;
  final bool isFavorite;
  final bool isUpdating;
  final String? error;

  ContentFavoriteState copyWith({
    bool? isLoading,
    bool? isFavorite,
    bool? isUpdating,
    String? error,
    bool clearError = false,
  }) => ContentFavoriteState(
    isLoading: isLoading ?? this.isLoading,
    isFavorite: isFavorite ?? this.isFavorite,
    isUpdating: isUpdating ?? this.isUpdating,
    error: clearError ? null : (error ?? this.error),
  );

  @override
  List<Object?> get props => [isLoading, isFavorite, isUpdating, error];
}

@injectable
class ContentFavoriteBloc
    extends Bloc<ContentFavoriteEvent, ContentFavoriteState> {
  ContentFavoriteBloc({
    required this.getContentCollections,
    required this.addFavorite,
    required this.removeFavorite,
  }) : super(const ContentFavoriteState()) {
    on<LoadContentFavoriteEvent>(_onLoad);
    on<ToggleContentFavoriteEvent>(_onToggle);
  }

  final GetContentCollectionsUsecase getContentCollections;
  final AddFavoriteUsecase addFavorite;
  final RemoveFavoriteUsecase removeFavorite;

  String? _contentId;

  Future<void> _onLoad(
    LoadContentFavoriteEvent event,
    Emitter<ContentFavoriteState> emit,
  ) async {
    _contentId = event.contentId;
    emit(const ContentFavoriteState(isLoading: true));
    final result = await getContentCollections(
      ContentFavoriteParams(contentId: event.contentId),
    );
    if (_contentId != event.contentId) return;
    result.fold(
      (failure) => emit(
        ContentFavoriteState(
          isLoading: false,
          isFavorite: false,
          error: _message(failure.message, 'Impossible de charger les favoris.'),
        ),
      ),
      (collections) => emit(
        ContentFavoriteState(
          isLoading: false,
          isFavorite: collections.favorite,
        ),
      ),
    );
  }

  Future<void> _onToggle(
    ToggleContentFavoriteEvent event,
    Emitter<ContentFavoriteState> emit,
  ) async {
    if (state.isLoading || state.isUpdating) return;
    _contentId = event.contentId;
    final baseState = state;
    final previous = baseState.isFavorite;
    emit(baseState.copyWith(isUpdating: true, clearError: true));
    final result = previous
        ? await removeFavorite(
            ContentFavoriteParams(contentId: event.contentId),
          )
        : await addFavorite(ContentFavoriteParams(contentId: event.contentId));
    if (_contentId != event.contentId) return;
    result.fold(
      (failure) => emit(
        baseState.copyWith(
          isUpdating: false,
          error: _message(failure.message, 'Impossible de modifier le favori.'),
        ),
      ),
      (toggle) => emit(
        baseState.copyWith(
          isFavorite: toggle.on,
          isUpdating: false,
          clearError: true,
        ),
      ),
    );
  }

  String _message(String? failureMessage, String fallback) {
    final value = failureMessage?.trim() ?? '';
    return value.isEmpty ? fallback : value;
  }
}
