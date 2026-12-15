import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/live/domaine/repository/live_repository.dart';

/// Bascule le rappel d'un direct ; renvoie `true` si le rappel est actif.
@lazySingleton
class SetLiveReminderUsecase implements UseCase<bool, String> {
  SetLiveReminderUsecase(this.repository);

  final LiveRepository repository;

  @override
  Future<Either<Failure, bool>> call(String liveId) {
    return repository.setReminder(liveId);
  }
}
