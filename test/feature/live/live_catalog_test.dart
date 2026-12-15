import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_catalog.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/presentation/live_stream_platform.dart';

LiveStream _stream({
  required String id,
  required LiveStreamStatus status,
  String startAt = '2026-12-20T09:00:00.000Z',
  bool isActive = false,
  String streamUrl = 'https://cdn.example.test/live.m3u8',
}) {
  return LiveStream(
    id: id,
    slug: id,
    title: 'Direct $id',
    streamUrl: streamUrl,
    isAudioOnly: false,
    startAt: startAt,
    isActive: isActive,
    status: status,
  );
}

void main() {
  group('LiveCatalog.activeStream', () {
    test('returns the stream with status live', () {
      final live = _stream(id: 'live', status: LiveStreamStatus.live);
      final catalog = LiveCatalog(
        streams: [
          _stream(id: 'later', status: LiveStreamStatus.scheduled),
          live,
        ],
      );

      expect(catalog.activeStream, live);
    });

    test('returns the stream flagged isActive when none is live', () {
      final flagged = _stream(
        id: 'flagged',
        status: LiveStreamStatus.scheduled,
        isActive: true,
      );
      final catalog = LiveCatalog(streams: [flagged]);

      expect(catalog.activeStream, flagged);
    });

    test('is null when no stream is live or active', () {
      final catalog = LiveCatalog(
        streams: [_stream(id: 'ended', status: LiveStreamStatus.ended)],
      );

      expect(catalog.activeStream, isNull);
    });
  });

  group('LiveCatalog.upcomingStreams', () {
    test('lists scheduled streams sorted by start time, excluding active', () {
      final active = _stream(id: 'active', status: LiveStreamStatus.live);
      final late = _stream(
        id: 'late',
        status: LiveStreamStatus.scheduled,
        startAt: '2026-12-25T10:00:00.000Z',
      );
      final early = _stream(
        id: 'early',
        status: LiveStreamStatus.scheduled,
        startAt: '2026-12-21T08:00:00.000Z',
      );
      final ended = _stream(id: 'ended', status: LiveStreamStatus.ended);
      final catalog = LiveCatalog(streams: [late, active, ended, early]);

      expect(catalog.upcomingStreams, [early, late]);
    });
  });

  group('isExternalLiveStreamUrl', () {
    test('detects YouTube and Facebook hosts', () {
      expect(
        isExternalLiveStreamUrl('https://www.youtube.com/watch?v=x'),
        isTrue,
      );
      expect(isExternalLiveStreamUrl('https://youtu.be/x'), isTrue);
      expect(isExternalLiveStreamUrl('https://m.facebook.com/live/x'), isTrue);
      expect(isExternalLiveStreamUrl('https://fb.watch/abc'), isTrue);
    });

    test('keeps HLS and other hosts on the in-app player', () {
      expect(
        isExternalLiveStreamUrl('https://cdn.example.test/live.m3u8'),
        isFalse,
      );
      expect(isExternalLiveStreamUrl('https://notyoutube.com/live'), isFalse);
      expect(isExternalLiveStreamUrl('not a url'), isFalse);
    });
  });
}
