import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/check_app_version_usecase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/open_store_usecase.dart';

import 'app_version_event.dart';
import 'app_version_state.dart';

@injectable
class AppVersionBloc extends Bloc<AppVersionEvent, AppVersionState> {
  AppVersionBloc({
    required this.checkAppVersionUseCase,
    required this.openStoreUsecase,
  }) : super(const AppVersionInitial()) {
    on<AppVersionCheckRequested>(_onCheckRequested);
    on<AppVersionUpdatePressed>(_onUpdatePressed);
  }

  final CheckAppVersionUseCase checkAppVersionUseCase;
  final OpenStoreUsecase openStoreUsecase;

  Future<void> _onCheckRequested(
    AppVersionCheckRequested event,
    Emitter<AppVersionState> emit,
  ) async {
    try {
      final result = await checkAppVersionUseCase.call(EmptyRequest());
      final isOutdated = result.fold((_) => false, (outdated) => outdated);
      emit(
        isOutdated ? const AppVersionOutdated() : const AppVersionUpToDate(),
      );
    } catch (_) {
      emit(const AppVersionUpToDate());
    }
  }

  Future<void> _onUpdatePressed(
    AppVersionUpdatePressed event,
    Emitter<AppVersionState> emit,
  ) async {
    await openStoreUsecase.call(EmptyRequest());
  }
}
