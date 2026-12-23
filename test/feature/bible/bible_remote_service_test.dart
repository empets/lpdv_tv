import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_book_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_chapter_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_marks_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_translation_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_verse_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/reading_plan_models.dart';
import 'package:lpdv_tv/feature/bible/data/remote_service/bible_remote_service_impl.dart';

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  const base = 'http://localhost:3011/api/v1';

  final translation = {
    'id': 't1',
    'code': 'LSG',
    'name': 'Louis Segond',
    'language': 'fr',
    'isDefault': true,
  };
  final book = {
    'book': 'JHN',
    'bookOrder': 43,
    'versesCount': 879,
    'code': 'JHN',
    'name': 'Jean',
    'abbr': 'Jn',
    'order': 43,
    'testament': 'NT',
    'section': 'Évangiles',
    'sectionCode': 'gospels',
    'chapters': 21,
  };
  final chapter = {'chapter': 1, 'versesCount': 51};
  final verse = {
    'id': 'v1',
    'translationCode': 'LSG',
    'book': 'JHN',
    'bookOrder': 43,
    'chapter': 1,
    'verse': 1,
    'text': 'Au commencement était la Parole',
  };
  final marks = {
    'bookmarks': [
      {'book': 'JHN', 'chapter': 1, 'verse': 1},
    ],
    'highlights': <Map<String, dynamic>>[],
    'notes': <Map<String, dynamic>>[],
  };
  final planSummary = {
    'id': 'p1',
    'slug': 'bible-en-1-an',
    'title': 'La Bible en 1 an',
    'description': 'Lecture quotidienne',
    'durationDays': 365,
    'progress': {'currentDay': 12, 'completedCount': 11},
  };
  final planProgress = {
    'currentDay': 2,
    'completedDays': [1],
  };
  final planDetail = {
    'id': 'p1',
    'slug': 'bible-en-1-an',
    'title': 'La Bible en 1 an',
    'description': 'Lecture quotidienne',
    'durationDays': 365,
    'days': [
      {
        'dayNumber': 1,
        'title': 'Jour 1',
        'references': [
          {'book': 'GEN', 'chapters': '1-2'},
        ],
        'notes': 'Prendre son temps',
      },
    ],
    'userProgress': null,
  };

  test('GET /bible/translations parses the list', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode([translation]), 200);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.getTranslations();

    expect(requests.single.method, 'GET');
    expect(requests.single.url.toString(), '$base/bible/translations');
    expect(result, isA<Success<List<BibleTranslationModel>>>());
    final items = (result as Success<List<BibleTranslationModel>>).data;
    expect(items.single.code, 'LSG');
    expect(items.single.isDefault, isTrue);
  });

  test('GET /bible/books forwards translation and lang', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode([book]), 200);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.getBooks(translation: 'LSG', lang: 'fr');

    expect(requests.single.method, 'GET');
    expect(
      requests.single.url.toString(),
      '$base/bible/books?translation=LSG&lang=fr',
    );
    final items = (result as Success<List<BibleBookModel>>).data;
    expect(items.single.name, 'Jean');
    expect(items.single.testament, 'NT');
    expect(items.single.chapters, 21);
  });

  test('GET /bible/books omits empty query params', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode([book]), 200);
    });
    final service = BibleRemoteServiceImpl(client);

    await service.getBooks(lang: 'fr');

    expect(requests.single.url.toString(), '$base/bible/books?lang=fr');
  });

  test('GET /bible/{book}/chapters forwards translation', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode([chapter]), 200);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.getChapters('JHN', translation: 'LSG');

    expect(
      requests.single.url.toString(),
      '$base/bible/JHN/chapters?translation=LSG',
    );
    final items = (result as Success<List<BibleChapterModel>>).data;
    expect(items.single.chapter, 1);
    expect(items.single.versesCount, 51);
  });

  test('GET /bible/{book}/{chapter} parses a bare verse array', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode([verse]), 200);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.getVerses(
      'JHN',
      1,
      translation: 'LSG',
    );

    expect(
      requests.single.url.toString(),
      '$base/bible/JHN/1?translation=LSG',
    );
    final items = (result as Success<List<BibleVerseModel>>).data;
    expect(items.single.verse, 1);
    expect(items.single.text, 'Au commencement était la Parole');
  });

  test('GET /bible/{book}/{chapter} parses the real data envelope', () async {
    final client = MockClient(
      (_) async => http.Response(
        jsonEncode({
          'data': [
            {...verse, 'book': 'Genèse', 'bookCode': 'GEN'},
          ],
          'meta': {
            'book': 'Genèse',
            'chapter': 1,
            'total': 1,
            'translation': 'LSG',
          },
        }),
        200,
      ),
    );
    final service = BibleRemoteServiceImpl(client);

    final result = await service.getVerses('Genèse', 1, translation: 'LSG');

    expect(result, isA<Success<List<BibleVerseModel>>>());
    final parsed = (result as Success<List<BibleVerseModel>>).data.single;
    expect(parsed.chapter, 1);
    expect(parsed.book, 'Genèse');
    expect(parsed.bookCode, 'GEN');
  });

  test('GET /bible/search sends query, translation, page and lang', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode({
          'data': [verse],
          'meta': {'total': 25, 'query': 'parole', 'translation': 'LSG'},
        }),
        200,
      );
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.searchVerses(
      query: 'parole',
      translation: 'LSG',
      page: 2,
      lang: 'fr',
    );

    expect(
      requests.single.url.toString(),
      '$base/bible/search?q=parole&translation=LSG&page=2&lang=fr',
    );
    final page = (result as Success<BibleSearchResponseModel>).data;
    expect(page.meta?.total, 25);
    expect(page.data?.single.verse, 1);
  });

  test('GET /bible/verse-of-the-day parses the verse', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode(verse), 200);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.getVerseOfTheDay(lang: 'fr');

    expect(
      requests.single.url.toString(),
      '$base/bible/verse-of-the-day?lang=fr',
    );
    final data = (result as Success<BibleVerseModel>).data;
    expect(data.book, 'JHN');
    expect(data.verse, 1);
  });

  test('GET /bible/marks parses bookmarks', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode(marks), 200);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.getMarks();

    expect(requests.single.method, 'GET');
    expect(requests.single.url.toString(), '$base/bible/marks');
    final data = (result as Success<BibleMarksModel>).data;
    expect(data.bookmarks?.single.book, 'JHN');
    expect(data.bookmarks?.single.verse, 1);
  });

  test('PUT /bible/marks sends the mark body and accepts an empty response', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response('', 200);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.setMark(
      book: 'JHN',
      chapter: 1,
      verse: 1,
      bookmarked: true,
    );

    expect(requests.single.method, 'PUT');
    expect(requests.single.url.toString(), '$base/bible/marks');
    expect(jsonDecode(requests.single.body), {
      'book': 'JHN',
      'chapter': 1,
      'verse': 1,
      'bookmarked': true,
    });
    expect(result, isA<Success<Unit>>());
  });

  test('GET /reading-plans parses summaries with progress', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode([planSummary]), 200);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.getReadingPlans();

    expect(requests.single.url.toString(), '$base/reading-plans');
    final items = (result as Success<List<ReadingPlanSummaryModel>>).data;
    expect(items.single.slug, 'bible-en-1-an');
    expect(items.single.progress?.completedCount, 11);
  });

  test('GET /reading-plans/{slug} parses the plan detail', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode(planDetail), 200);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.getReadingPlan('bible-en-1-an');

    expect(
      requests.single.url.toString(),
      '$base/reading-plans/bible-en-1-an',
    );
    final detail = (result as Success<ReadingPlanDetailModel>).data;
    expect(detail.days?.single.dayNumber, 1);
    expect(detail.days?.single.references?.single.chapters, '1-2');
    expect(detail.userProgress, isNull);
  });

  test('POST /reading-plans/{slug}/start sends an empty body', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode(planProgress), 201);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.startReadingPlan('bible-en-1-an');

    expect(requests.single.method, 'POST');
    expect(
      requests.single.url.toString(),
      '$base/reading-plans/bible-en-1-an/start',
    );
    expect(jsonDecode(requests.single.body), <String, dynamic>{});
    final progress = (result as Success<ReadingPlanProgressModel>).data;
    expect(progress.currentDay, 2);
    expect(progress.completedDays, [1]);
  });

  test('POST /reading-plans/{slug}/progress sends the day body', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode(planProgress), 201);
    });
    final service = BibleRemoteServiceImpl(client);

    final result = await service.markReadingPlanDay('bible-en-1-an', 2);

    expect(requests.single.method, 'POST');
    expect(
      requests.single.url.toString(),
      '$base/reading-plans/bible-en-1-an/progress',
    );
    expect(jsonDecode(requests.single.body), {'day': 2});
    expect(result, isA<Success<ReadingPlanProgressModel>>());
  });
}
