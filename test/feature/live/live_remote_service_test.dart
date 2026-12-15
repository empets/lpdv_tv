import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/live/data/remote_service/live_remote_service_impl.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/request/live_chat_message_request.dart';

const _liveId = '00000000-0000-0000-0000-000000000001';
const _streamJson = {
  'id': _liveId,
  'slug': 'culte',
  'title': 'Culte',
  'streamUrl': 'https://cdn.example.test/live.m3u8',
  'isAudioOnly': false,
  'startAt': '2026-12-20T09:00:00.000Z',
  'isActive': true,
  'status': 'live',
};
const _chatJson = {
  'id': '00000000-0000-0000-0000-000000000002',
  'liveId': _liveId,
  'userId': '00000000-0000-0000-0000-000000000003',
  'userName': 'Jean',
  'body': 'Amen',
  'createdAt': '2026-12-20T09:01:00.000Z',
};

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  const base = 'http://localhost:3011/api/v1';

  LiveRemoteServiceImpl serviceWith(
    Future<http.Response> Function(http.Request) handler,
    List<http.Request> captured,
  ) {
    final client = MockClient((request) {
      captured.add(request);
      return handler(request);
    });
    return LiveRemoteServiceImpl(client);
  }

  http.Response json(Object body, [int status = 200]) =>
      http.Response(jsonEncode(body), status);

  test('GET /livestreams sends status and lang, maps bare array', () async {
    final captured = <http.Request>[];
    final service = serviceWith((_) async => json([_streamJson]), captured);

    final result = await service.getLiveStreams(
      status: LiveStreamFilter.live,
      lang: 'fr',
    );

    expect(captured.single.method, 'GET');
    expect(
      captured.single.url.toString(),
      '$base/livestreams?status=live&lang=fr',
    );
    expect(result, isA<Success>());
    final models = (result as Success).data as List;
    expect(models.single.title, 'Culte');
  });

  test('GET /livestreams maps paginated envelope from data', () async {
    final captured = <http.Request>[];
    final service = serviceWith(
      (_) async => json({
        'data': [_streamJson],
        'meta': {'total': 1, 'page': 1, 'perPage': 20, 'lastPage': 1},
      }),
      captured,
    );

    final result = await service.getLiveStreams();

    expect(captured.single.url.toString(), '$base/livestreams');
    expect((result as Success).data.length, 1);
  });

  test('GET /livestreams/{idOrSlug} encodes the path segment', () async {
    final captured = <http.Request>[];
    final service = serviceWith((_) async => json(_streamJson), captured);

    await service.getLiveStream('culte du dimanche');

    expect(
      captured.single.url.toString(),
      '$base/livestreams/culte%20du%20dimanche',
    );
  });

  // BLOCKED: shared ApiResult._resolveStatusOnlyFallback casts a top-level
  // string `status` (LiveStream.status) to Map -> ServerError, so a single
  // LiveStream object never maps. Needs a shared-core decision; see tasks.md
  // 1.2. Remove `skip` once resolved.
  test(
    'GET /livestreams/{idOrSlug} maps a single livestream object',
    skip: 'blocked: shared ApiResult rejects string `status` on single objects',
    () async {
      final service = serviceWith(
        (_) async => json(_streamJson),
        <http.Request>[],
      );

      final result = await service.getLiveStream('culte');

      expect((result as Success).data.slug, 'culte');
    },
  );

  test('GET /livestreams/viewers joins ids with raw commas', () async {
    final captured = <http.Request>[];
    final service = serviceWith(
      (_) async => json({'a-id': 3, 'b-id': 12}),
      captured,
    );

    final result = await service.getViewerCounts(['a-id', 'b-id']);

    expect(
      captured.single.url.toString(),
      '$base/livestreams/viewers?ids=a-id,b-id',
    );
    expect((result as Success).data, {'a-id': 3, 'b-id': 12});
  });

  test('GET /livestreams/viewers skips the request when no ids', () async {
    final captured = <http.Request>[];
    final service = serviceWith((_) async => json({}), captured);

    final result = await service.getViewerCounts([]);

    expect(captured, isEmpty);
    expect((result as Success).data, isEmpty);
  });

  test('GET /livestreams/{id}/viewers accepts a count object', () async {
    final captured = <http.Request>[];
    final service = serviceWith((_) async => json({'count': 7}), captured);

    final result = await service.getViewerCount(_liveId);

    expect(
      captured.single.url.toString(),
      '$base/livestreams/$_liveId/viewers',
    );
    expect((result as Success).data, 7);
  });

  test('GET /livestreams/{id}/chat sends limit and maps messages', () async {
    final captured = <http.Request>[];
    final service = serviceWith((_) async => json([_chatJson]), captured);

    final result = await service.getChatMessages(_liveId, limit: 50);

    expect(
      captured.single.url.toString(),
      '$base/livestreams/$_liveId/chat?limit=50',
    );
    expect((result as Success).data.single.userName, 'Jean');
  });

  test('POST /livestreams/{id}/chat sends liveId and body', () async {
    final captured = <http.Request>[];
    final service = serviceWith((_) async => http.Response('', 201), captured);

    final result = await service.sendChatMessage(
      LiveChatMessageRequest(liveId: _liveId, body: 'Amen'),
    );

    expect(captured.single.method, 'POST');
    expect(captured.single.url.toString(), '$base/livestreams/$_liveId/chat');
    expect(jsonDecode(captured.single.body), {
      'liveId': _liveId,
      'body': 'Amen',
    });
    expect(result, isA<Success>());
  });

  test('GET /livestreams/livestream-reminders reads livestream ids', () async {
    final captured = <http.Request>[];
    final service = serviceWith(
      (_) async => json({
        'data': [
          {'liveId': _liveId},
          {'id': 'other-id'},
          42,
        ],
      }),
      captured,
    );

    final result = await service.getRemindedLiveStreamIds();

    expect(
      captured.single.url.toString(),
      '$base/livestreams/livestream-reminders',
    );
    expect((result as Success).data, {_liveId, 'other-id'});
  });

  test('POST /livestreams/{id}/remind returns reminded flag', () async {
    final captured = <http.Request>[];
    final service = serviceWith(
      (_) async => json({'reminded': true}, 201),
      captured,
    );

    final result = await service.setReminder(_liveId);

    expect(captured.single.method, 'POST');
    expect(captured.single.url.toString(), '$base/livestreams/$_liveId/remind');
    expect((result as Success).data.reminded, isTrue);
  });
}
