import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/notification/data/models/notification_models.dart';

void main() {
  const notificationJson = {
    'id': 'notification-1',
    'type': 'new-content',
    'title': 'Nouveau contenu',
    'message': 'Un nouveau message est disponible.',
    'read': false,
    'createdAt': '2026-12-17T10:30:00.000Z',
  };

  test('parses notification when optional data is absent', () {
    final model = AppNotificationModel.fromJson(notificationJson);

    expect(model.id, 'notification-1');
    expect(model.read, isFalse);
    expect(model.createdAt, DateTime.utc(2026, 12, 17, 10, 30));
    expect(model.data, isNull);
  });

  test('parses optional notification data and pagination metadata', () {
    final page = NotificationPageModel.fromJson({
      'data': [
        {
          ...notificationJson,
          'data': {'contentId': 'content-1'},
        },
      ],
      'meta': {'total': 4, 'unread': 2, 'page': 1, 'perPage': 20},
    });

    expect(page.notifications.single.data, {'contentId': 'content-1'});
    expect(page.total, 4);
    expect(page.unread, 2);
    expect(page.page, 1);
    expect(page.perPage, 20);
    expect(page.toDomain().notifications.single.title, 'Nouveau contenu');
  });
}
