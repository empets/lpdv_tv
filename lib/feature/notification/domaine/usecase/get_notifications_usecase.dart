import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/notification/domaine/entities/notification_page.dart';
import 'package:lpdv_tv/feature/notification/domaine/repository/notification_repository.dart';

class GetNotificationsParams {
  const GetNotificationsParams({this.page = 1, this.perPage = 20});

  final int page;
  final int perPage;
}

@lazySingleton
class GetNotificationsUsecase
    implements UseCase<NotificationPage, GetNotificationsParams> {
  GetNotificationsUsecase(this.repository);

  final NotificationRepository repository;

  @override
  Future<Either<Failure, NotificationPage>> call(
    GetNotificationsParams params,
  ) => repository.getNotifications(page: params.page, perPage: params.perPage);
}
