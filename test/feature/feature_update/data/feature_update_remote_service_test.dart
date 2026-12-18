import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/exception.dart';
import 'package:lpdv_tv/feature/feature_update/data/models/feature_update_model.dart';
import 'package:lpdv_tv/feature/feature_update/data/remote_service/feature_update_remote_service_impl.dart';

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  const base = 'http://localhost:3011/api/v1';
  final announcement = {
    'id': 'feature-1',
    'title': 'Nouveau lecteur',
    'description': 'Une nouvelle expérience de lecture.',
    'isRequired': true,
  };

  test('GET feature-updates/current sends a GET to the endpoint', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode(announcement), 200);
    });

    await FeatureUpdateRemoteServiceImpl(client).getCurrent();

    expect(requests.single.method, 'GET');
    expect(requests.single.url.toString(), '$base/feature-updates/current');
  });

  test('parses a plain announcement object', () async {
    final client = MockClient(
      (_) async => http.Response(jsonEncode(announcement), 200),
    );

    final result = await FeatureUpdateRemoteServiceImpl(client).getCurrent();

    final model = (result as Success<FeatureUpdateModel?>).data;
    expect(model?.id, 'feature-1');
    expect(model?.isRequired, isTrue);
  });

  test('parses an announcement wrapped in a data envelope', () async {
    final client = MockClient(
      (_) async => http.Response(jsonEncode({'data': announcement}), 200),
    );

    final result = await FeatureUpdateRemoteServiceImpl(client).getCurrent();

    expect((result as Success<FeatureUpdateModel?>).data?.id, 'feature-1');
  });

  test('an empty body yields no announcement', () async {
    final client = MockClient((_) async => http.Response('', 204));

    final result = await FeatureUpdateRemoteServiceImpl(client).getCurrent();

    expect(result, isA<Success<FeatureUpdateModel?>>());
    expect((result as Success<FeatureUpdateModel?>).data, isNull);
  });

  test('an invalid payload yields a server error', () async {
    final client = MockClient(
      (_) async => http.Response(jsonEncode({'title': 'Sans id'}), 200),
    );

    final result = await FeatureUpdateRemoteServiceImpl(client).getCurrent();

    expect(result, isA<ServerError<FeatureUpdateModel?>>());
  });

  test('a 500 response throws InternalException', () async {
    final client = MockClient((_) async => http.Response('ko', 500));

    expect(
      () => FeatureUpdateRemoteServiceImpl(client).getCurrent(),
      throwsA(isA<InternalException>()),
    );
  });
}
