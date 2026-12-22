import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/media/youtube_url.dart';

void main() {
  const id = 'dQw4w9WgXcQ';

  group('extractYouTubeId', () {
    test('extracts the id from watch, youtu.be, shorts, embed and live urls', () {
      final urls = [
        'https://www.youtube.com/watch?v=$id',
        'https://youtube.com/watch?v=$id&t=2361s',
        'https://m.youtube.com/watch?v=$id',
        'https://youtu.be/$id',
        'https://www.youtube.com/shorts/$id',
        'https://www.youtube.com/embed/$id',
        'https://www.youtube.com/live/$id',
        'https://www.youtube-nocookie.com/embed/$id',
        'www.youtube.com/watch?v=$id',
      ];
      for (final url in urls) {
        expect(extractYouTubeId(url), id, reason: url);
      }
    });

    test('returns null for invalid ids and non-YouTube urls', () {
      expect(extractYouTubeId('https://www.youtube.com/watch?v=short'), isNull);
      expect(extractYouTubeId('https://youtu.be/tooLongVideoId'), isNull);
      expect(extractYouTubeId('https://www.youtube.com/watch'), isNull);
      expect(extractYouTubeId('https://example.com/watch?v=$id'), isNull);
      expect(
        extractYouTubeId('https://cdn.example.test/live.m3u8'),
        isNull,
      );
      expect(extractYouTubeId('https://cdn.example.test/video.mp4'), isNull);
      expect(extractYouTubeId(''), isNull);
      expect(extractYouTubeId(null), isNull);
    });
  });

  group('isYouTubeUrl', () {
    test('recognizes YouTube hosts', () {
      expect(isYouTubeUrl('https://www.youtube.com/watch?v=$id'), isTrue);
      expect(isYouTubeUrl('https://youtu.be/$id'), isTrue);
      expect(isYouTubeUrl('https://m.youtube-nocookie.com/embed/$id'), isTrue);
      expect(isYouTubeUrl('https://www.youtube.com/shorts/$id'), isTrue);
    });

    test('rejects non-YouTube urls', () {
      expect(isYouTubeUrl('https://cdn.example.test/live.m3u8'), isFalse);
      expect(isYouTubeUrl('https://cdn.example.test/video.mp4'), isFalse);
      expect(isYouTubeUrl('https://notyoutube.com/watch?v=$id'), isFalse);
      expect(isYouTubeUrl('not a url'), isFalse);
      expect(isYouTubeUrl(''), isFalse);
      expect(isYouTubeUrl(null), isFalse);
    });
  });
}
