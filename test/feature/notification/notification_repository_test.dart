import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_error.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/notification/data/models/notification_models.dart';
import 'package:lpdv_tv/feature/notification/data/remote_service/notification_remote_service.dart';
import 'package:lpdv_tv/feature/notification/data/repository/notification_repository_impl.dart';

void main() {
  test('repository maps data and propagates remote failures', () async {
    final remote = _FakeNotificationRemoteService();
    final repository = NotificationRepositoryImpl(remote);

    final result = await repository.getNotifications(page: 1, perPage: 20);
    final failedResult = await NotificationRepositoryImpl(
      _FakeNotificationRemoteService(fail: true),
    ).getNotifications(page: 1, perPage: 20);

    expect(result.isRight(), isTrue);
    expect(
      result.getOrElse(() => throw StateError('Expected success')).unread,
      1,
    );
    expect(failedResult.isLeft(), isTrue);
  });
}

class _FakeNotificationRemoteService implements NotificationRemoteService {
  _FakeNotificationRemoteService({this.fail = false});

  final bool fail;

  @override
  Future<ApiResult<NotificationPageModel>> getNotifications({
    required int page,
    required int perPage,
  }) async {
    if (fail) {
      return Failed(ApiError(code: '500', message: 'Erreur de test'));
    }
    return Success(
      const NotificationPageModel(
        notifications: [],
        total: 1,
        unread: 1,
        page: 1,
        perPage: 20,
      ),
    );
  }

  @override
  Future<ApiResult<bool>> markAllAsRead() async => Success(true);

  @override
  Future<ApiResult<bool>> markAsRead(String id) async => Success(true);
}
