import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/favorites/data/models/content_collections_model.dart';
import 'package:lpdv_tv/feature/favorites/data/remote_service/favorites_remote_service_impl.dart';

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  const base = 'http://localhost:3011/api/v1';
  const contentId = 'content-1';

  test('GET /contents/{id}/collections parses collections state', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode({
          'favorite': true,
          'watchLater': false,
          'playlistIds': ['playlist-1', 'playlist-2'],
        }),
        200,
      );
    });
    final service = FavoritesRemoteServiceImpl(client);

    final result = await service.getContentCollections(contentId);

    expect(requests.single.method, 'GET');
    expect(
      requests.single.url.toString(),
      '$base/contents/$contentId/collections',
    );
    expect(result, isA<Success<ContentCollectionsModel>>());
    final model = (result as Success<ContentCollectionsModel>).data;
    expect(model.favorite, isTrue);
    expect(model.watchLater, isFalse);
    expect(model.playlistIds, ['playlist-1', 'playlist-2']);
  });

  test('POST /favorites/{id} sends an empty JSON body and parses on', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode({'on': true}), 201);
    });
    final service = FavoritesRemoteServiceImpl(client);

    final result = await service.addFavorite(contentId);

    expect(requests.single.method, 'POST');
    expect(requests.single.url.toString(), '$base/favorites/$contentId');
    expect(jsonDecode(requests.single.body), isEmpty);
    expect(result, isA<Success<FavoriteToggleModel>>());
    expect((result as Success<FavoriteToggleModel>).data.on, isTrue);
  });

  test('DELETE /favorites/{id} parses on false', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode({'on': false}), 200);
    });
    final service = FavoritesRemoteServiceImpl(client);

    final result = await service.removeFavorite(contentId);

    expect(requests.single.method, 'DELETE');
    expect(requests.single.url.toString(), '$base/favorites/$contentId');
    expect(result, isA<Success<FavoriteToggleModel>>());
    expect((result as Success<FavoriteToggleModel>).data.on, isFalse);
  });
}
