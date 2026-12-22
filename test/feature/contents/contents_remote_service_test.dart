import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/contents/data/models/search_result_model.dart';
import 'package:lpdv_tv/feature/contents/data/remote_service/contents_remote_service_impl.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  const base = 'http://localhost:3011/api/v1';
  final content = {
    'id': 'content-1',
    'title': 'La grâce',
    'slug': 'la-grace',
    'type': 'video',
  };

  test('GET /contents sends filters, pagination and lang', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode({
          'data': [content],
          'meta': {'total': 1, 'page': 1, 'perPage': 12, 'lastPage': 1},
        }),
        200,
      );
    });
    final service = ContentsRemoteServiceImpl(client);

    final result = await service.getContents(
      type: 'video',
      sort: 'popular',
      page: 1,
      perPage: 12,
      lang: 'fr',
    );

    expect(requests.single.method, 'GET');
    expect(
      requests.single.url.toString(),
      '$base/contents?type=video&sort=popular&page=1&perPage=12&lang=fr',
    );
    expect(result, isA<Success<PageContentModel>>());
    final page = (result as Success<PageContentModel>).data;
    expect(page.data.single.title, 'La grâce');
    expect(page.meta.lastPage, 1);
  });

  test('GET /contents omits empty optional filters', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode({
          'data': <Object>[],
          'meta': {'total': 0, 'page': 1, 'perPage': 12, 'lastPage': 1},
        }),
        200,
      );
    });
    final service = ContentsRemoteServiceImpl(client);

    await service.getContents();

    expect(
      requests.single.url.toString(),
      '$base/contents?page=1&perPage=12&lang=fr',
    );
  });

  test('GET /contents forwards intervenantId when provided', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode({
          'data': [content],
          'meta': {'total': 1, 'page': 1, 'perPage': 12, 'lastPage': 1},
        }),
        200,
      );
    });
    final service = ContentsRemoteServiceImpl(client);

    await service.getContents(
      intervenantId: '6646b331-d261-4495-9772-3269f9b11c52',
      lang: 'fr',
    );

    expect(
      requests.single.url.toString(),
      '$base/contents?intervenantId=6646b331-d261-4495-9772-3269f9b11c52&page=1&perPage=12&lang=fr',
    );
  });

  test('GET /search sends query, type and parses SearchHit envelope', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode({
          'data': [
            {
              'id': 'hit-1',
              'title': 'La grâce',
              'type': 'article',
              'categoryId': null,
              'intervenantId': null,
              'publishedAt': 1700000000,
            },
          ],
          'meta': {'total': 1, 'page': 1, 'perPage': 12, 'query': 'grace'},
        }),
        200,
      );
    });
    final service = ContentsRemoteServiceImpl(client);

    final result = await service.search(query: 'grace');

    expect(requests.single.method, 'GET');
    expect(
      requests.single.url.toString(),
      '$base/search?q=grace&page=1&perPage=12&lang=fr',
    );
    expect(result, isA<Success<SearchResultModel>>());
    final search = (result as Success<SearchResultModel>).data;
    expect(search.data.single.title, 'La grâce');
    expect(search.data.single.type, 'article');
    expect(search.meta.query, 'grace');
    expect(search.meta.total, 1);
  });

  test('GET /search encodes the query and forwards the type filter', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode({
          'data': <Object>[],
          'meta': {'total': 0, 'page': 1, 'perPage': 12, 'query': 'la grâce'},
        }),
        200,
      );
    });
    final service = ContentsRemoteServiceImpl(client);

    await service.search(query: 'la grâce', type: 'video');

    final url = requests.single.url;
    expect(url.path, '/api/v1/search');
    expect(url.queryParameters['q'], 'la grâce');
    expect(url.queryParameters['type'], 'video');
    expect(url.queryParameters['page'], '1');
    expect(url.queryParameters['perPage'], '12');
    expect(url.queryParameters['lang'], 'fr');
  });
}
