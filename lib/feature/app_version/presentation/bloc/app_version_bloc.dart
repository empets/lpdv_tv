import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/app_version/data/local_service/app_update_dismissed_storage.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_update_decision.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/check_app_version_usecase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/open_store_usecase.dart';

import 'app_version_event.dart';
import 'app_version_state.dart';

@injectable
class AppVersionBloc extends Bloc<AppVersionEvent, AppVersionState> {
  AppVersionBloc({
    required this.checkAppVersionUseCase,
    required this.openStoreUsecase,
    required this.dismissedStorage,
  }) : super(const AppVersionInitial()) {
    on<AppVersionCheckRequested>(_onCheckRequested);
    on<AppVersionUpdatePressed>(_onUpdatePressed);
    on<AppVersionDismissed>(_onDismissed);
  }

  final CheckAppVersionUseCase checkAppVersionUseCase;
  final OpenStoreUsecase openStoreUsecase;
  final AppUpdateDismissedStorage dismissedStorage;

  String? _storeUrl;

  Future<void> _onCheckRequested(
    AppVersionCheckRequested event,
    Emitter<AppVersionState> emit,
  ) async {
    try {
      final result = await checkAppVersionUseCase.call(EmptyRequest());
      final decision = result.fold(
        (_) => const AppUpdateDecision.none(),
        (decision) => decision,
      );
      _storeUrl = decision.storeUrl;
      switch (decision.kind) {
        case AppUpdateDecisionKind.required:
          emit(const AppVersionOutdated());
        case AppUpdateDecisionKind.optional:
          emit(AppVersionOptionalUpdate(decision.latestVersion!));
        case AppUpdateDecisionKind.none:
          emit(const AppVersionUpToDate());
      }
    } catch (_) {
      emit(const AppVersionUpToDate());
    }
  }

  Future<void> _onUpdatePressed(
    AppVersionUpdatePressed event,
    Emitter<AppVersionState> emit,
  ) async {
    final current = state;
    if (current is AppVersionOptionalUpdate) {
      await _markDismissed(current.latestVersion.toString());
      if (!isClosed) emit(const AppVersionUpToDate());
      await openStoreUsecase.call(storeUrl: _storeUrl);
      return;
    }
    await openStoreUsecase.call(storeUrl: _storeUrl);
  }

  Future<void> _onDismissed(
    AppVersionDismissed event,
    Emitter<AppVersionState> emit,
  ) async {
    final current = state;
    if (current is! AppVersionOptionalUpdate) return;
    await _markDismissed(current.latestVersion.toString());
    if (!isClosed) emit(const AppVersionUpToDate());
  }

  Future<void> _markDismissed(String version) async {
    try {
      await dismissedStorage.markDismissed(version);
    } catch (_) {
      // Fail-open : l'application reste utilisable même si l'écriture échoue.
    }
  }
}
