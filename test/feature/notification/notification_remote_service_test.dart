import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/notification/data/remote_service/notification_remote_service_impl.dart';

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  const base = 'http://localhost:3011/api/v1';
  final notification = {
    'id': 'notification-1',
    'type': 'new-content',
    'title': 'Nouveau contenu',
    'message': 'Un nouveau message est disponible.',
    'read': false,
    'createdAt': '2026-12-17T10:30:00.000Z',
  };

  test('GET /notifications sends pagination and parses envelope', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode({
          'data': [notification],
          'meta': {'total': 4, 'unread': 2, 'page': 2, 'perPage': 10},
        }),
        200,
      );
    });
    final service = NotificationRemoteServiceImpl(client);

    final result = await service.getNotifications(page: 2, perPage: 10);

    expect(requests.single.method, 'GET');
    expect(
      requests.single.url.toString(),
      '$base/notifications?page=2&perPage=10',
    );
    expect(result, isA<Success>());
    final page = (result as Success).data;
    expect(page.notifications.single.title, 'Nouveau contenu');
    expect(page.unread, 2);
    expect(page.page, 2);
  });

  test(
    'POST notification read endpoints return confirmed read state',
    () async {
      final requests = <http.Request>[];
      final client = MockClient((request) async {
        requests.add(request);
        return http.Response(jsonEncode({'read': true}), 201);
      });
      final service = NotificationRemoteServiceImpl(client);

      final single = await service.markAsRead('id with space');
      final all = await service.markAllAsRead();

      expect(requests[0].method, 'POST');
      expect(
        requests[0].url.toString(),
        '$base/notifications/id%20with%20space/read',
      );
      expect(requests[1].url.toString(), '$base/notifications/read-all');
      expect(jsonDecode(requests[0].body), isEmpty);
      expect(jsonDecode(requests[1].body), isEmpty);
      expect((single as Success).data, isTrue);
      expect((all as Success).data, isTrue);
    },
  );
}
