import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/notification/data/models/notification_models.dart';

abstract class NotificationRemoteService {
  Future<ApiResult<NotificationPageModel>> getNotifications({
    required int page,
    required int perPage,
  });

  Future<ApiResult<bool>> markAsRead(String id);

  Future<ApiResult<bool>> markAllAsRead();
}
