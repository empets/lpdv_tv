import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/content-view/data/remote_service/content_view_remote_service_impl.dart';

const _contentId = '00000000-0000-0000-0000-000000000001';
const _sessionId = '00000000-0000-0000-0000-000000000000';

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  const base = 'http://localhost:3011/api/v1';

  ContentViewRemoteServiceImpl serviceWith(
    Future<http.Response> Function(http.Request) handler,
    List<http.Request> captured,
  ) {
    final client = MockClient((request) {
      captured.add(request);
      return handler(request);
    });
    return ContentViewRemoteServiceImpl(client);
  }

  http.Response json(Object body, [int status = 200]) =>
      http.Response(jsonEncode(body), status);

  test('POST /analytics/view sends contentId and sessionId', () async {
    final captured = <http.Request>[];
    final service = serviceWith((_) async => json({'viewed': true}), captured);

    final result = await service.recordView(_contentId, _sessionId);

    expect(captured.single.method, 'POST');
    expect(captured.single.url.toString(), '$base/analytics/view');
    expect(jsonDecode(captured.single.body), {
      'contentId': _contentId,
      'sessionId': _sessionId,
    });
    expect(result, isA<Success<bool>>());
    expect((result as Success<bool>).data, isTrue);
  });

  test('POST /analytics/view maps viewed false', () async {
    final captured = <http.Request>[];
    final service = serviceWith(
      (_) async => json({'viewed': false}, 201),
      captured,
    );

    final result = await service.recordView(_contentId, _sessionId);

    expect(result, isA<Success<bool>>());
    expect((result as Success<bool>).data, isFalse);
  });
}
