import 'package:dartz/dartz.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/notification/domaine/entities/notification_page.dart';

abstract class NotificationRepository {
  Future<Either<Failure, NotificationPage>> getNotifications({
    required int page,
    required int perPage,
  });

  Future<Either<Failure, bool>> markAsRead(String id);

  Future<Either<Failure, bool>> markAllAsRead();
}
