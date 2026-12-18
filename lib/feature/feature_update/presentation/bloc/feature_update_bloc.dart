import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/usecase/check_feature_update_usecase.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/usecase/mark_feature_update_seen_usecase.dart';

import 'feature_update_event.dart';
import 'feature_update_state.dart';

@injectable
class FeatureUpdateBloc extends Bloc<FeatureUpdateEvent, FeatureUpdateState> {
  FeatureUpdateBloc({
    required this.checkFeatureUpdateUseCase,
    required this.markFeatureUpdateSeenUsecase,
  }) : super(const FeatureUpdateInitial()) {
    on<FeatureUpdateCheckRequested>(_onCheckRequested);
    on<FeatureUpdateDismissed>(_onHandled);
    on<FeatureUpdateActionPressed>(_onHandled);
  }

  final CheckFeatureUpdateUseCase checkFeatureUpdateUseCase;
  final MarkFeatureUpdateSeenUsecase markFeatureUpdateSeenUsecase;

  Future<void> _onCheckRequested(
    FeatureUpdateCheckRequested event,
    Emitter<FeatureUpdateState> emit,
  ) async {
    final result = await checkFeatureUpdateUseCase.call(EmptyRequest());

    result.fold(
      (failure) => emit(const FeatureUpdateNone()),
      (update) => emit(_stateFor(update)),
    );
  }

  FeatureUpdateState _stateFor(FeatureUpdate? update) {
    if (update == null) return const FeatureUpdateNone();
    if (update.isRequired) return FeatureUpdateRequired(update);
    return FeatureUpdateOptional(update);
  }

  Future<void> _onHandled(
    FeatureUpdateEvent event,
    Emitter<FeatureUpdateState> emit,
  ) async {
    final update = switch (state) {
      FeatureUpdateOptional(:final update) => update,
      FeatureUpdateRequired(:final update) => update,
      _ => null,
    };
    if (update == null) return;

    await markFeatureUpdateSeenUsecase.call(update.id);
    emit(const FeatureUpdateNone());
  }
}
