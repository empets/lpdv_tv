import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/notification/data/models/notification_models.dart';
import 'package:lpdv_tv/feature/notification/data/remote_service/notification_remote_service.dart';

@LazySingleton(as: NotificationRemoteService)
class NotificationRemoteServiceImpl implements NotificationRemoteService {
  NotificationRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  @override
  Future<ApiResult<NotificationPageModel>> getNotifications({
    required int page,
    required int perPage,
  }) => getRequest<NotificationPageModel>(
    client: httpClient,
    baseUrl: AppConfig.baseUrl,
    endpoint: 'notifications?page=$page&perPage=$perPage',
    fromJson: (json) => NotificationPageModel.fromJson(
      json as Map<String, dynamic>,
    ),
    isPosRequest: false,
  );

  @override
  Future<ApiResult<bool>> markAsRead(String id) => postRequest<bool>(
    client: httpClient,
    baseUrl: AppConfig.baseUrl,
    endpoint: 'notifications/${Uri.encodeComponent(id)}/read',
    body: const <String, dynamic>{},
    fromJson: (json) => NotificationReadResultModel.fromJson(
      json as Map<String, dynamic>,
    ).read,
  );

  @override
  Future<ApiResult<bool>> markAllAsRead() => postRequest<bool>(
    client: httpClient,
    baseUrl: AppConfig.baseUrl,
    endpoint: 'notifications/read-all',
    body: const <String, dynamic>{},
    fromJson: (json) => NotificationReadResultModel.fromJson(
      json as Map<String, dynamic>,
    ).read,
  );
}
