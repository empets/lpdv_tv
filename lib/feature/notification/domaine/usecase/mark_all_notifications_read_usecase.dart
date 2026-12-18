import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/notification/domaine/repository/notification_repository.dart';

@lazySingleton
class MarkAllNotificationsReadUsecase implements UseCase<bool, EmptyRequest> {
  MarkAllNotificationsReadUsecase(this.repository);

  final NotificationRepository repository;

  @override
  Future<Either<Failure, bool>> call(EmptyRequest params) =>
      repository.markAllAsRead();
}
