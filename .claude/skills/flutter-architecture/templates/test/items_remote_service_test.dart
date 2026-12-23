import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:{{package}}/config/env.dart';
import 'package:{{package}}/core/model/api/api_result.dart';
import 'package:{{package}}/feature/{{feature}}/data/models/item_model.dart';
import 'package:{{package}}/feature/{{feature}}/data/remote_service/items_remote_service_impl.dart';

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  test('GET items sends pagination and parses data envelope', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode({
          'data': [
            {'id': '1', 'title': 'Item 1'},
          ],
        }),
        200,
      );
    });
    final service = ItemsRemoteServiceImpl(client);

    final result = await service.getItems(page: 2, perPage: 10);

    expect(requests.single.method, 'GET');
    expect(requests.single.url.queryParameters['page'], '2');
    expect(requests.single.url.queryParameters['perPage'], '10');
    expect(result, isA<Success<List<ItemModel>>>());
    final data = (result as Success<List<ItemModel>>).data;
    expect(data.single.title, 'Item 1');
  });

  test('non-2xx returns a ServerError', () async {
    final client = MockClient(
      (_) async => http.Response(
        jsonEncode({'error': {'code': '500', 'message': 'Boom'}}),
        500,
      ),
    );
    final service = ItemsRemoteServiceImpl(client);

    final result = await service.getItems(page: 1, perPage: 10);

    expect(result, isA<ServerError<List<ItemModel>>>());
  });
}
