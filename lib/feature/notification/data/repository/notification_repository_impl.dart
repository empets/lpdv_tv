import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/notification/data/remote_service/notification_remote_service.dart';
import 'package:lpdv_tv/feature/notification/domaine/entities/notification_page.dart';
import 'package:lpdv_tv/feature/notification/domaine/repository/notification_repository.dart';

@LazySingleton(as: NotificationRepository)
class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl(this._remoteService);

  final NotificationRemoteService _remoteService;

  @override
  Future<Either<Failure, NotificationPage>> getNotifications({
    required int page,
    required int perPage,
  }) => handlerRequestMapToDomain(
    request: () =>
        _remoteService.getNotifications(page: page, perPage: perPage),
    mapping: (model) => model.toDomain(),
  );

  @override
  Future<Either<Failure, bool>> markAsRead(String id) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.markAsRead(id),
        mapping: (read) => read,
      );

  @override
  Future<Either<Failure, bool>> markAllAsRead() => handlerRequestMapToDomain(
    request: () => _remoteService.markAllAsRead(),
    mapping: (read) => read,
  );
}
