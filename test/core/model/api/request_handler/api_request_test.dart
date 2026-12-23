import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/core/model/error/exception.dart';

void main() {
  group('putRequest', () {
    test('sends a JSON PUT body and maps the response', () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response('{"bookmarked":true}', 200);
      });

      final result = await putRequest<Map<String, dynamic>>(
        client: client,
        baseUrl: 'https://example.test/api',
        endpoint: 'bible/marks',
        body: {
          'book': 'JHN',
          'chapter': 1,
          'verse': 1,
          'bookmarked': true,
        },
        fromJson: (item) => item as Map<String, dynamic>,
      );

      expect(captured.method, 'PUT');
      expect(captured.url.toString(), 'https://example.test/api/bible/marks');
      expect(jsonDecode(captured.body), {
        'book': 'JHN',
        'chapter': 1,
        'verse': 1,
        'bookmarked': true,
      });
      expect(result, isA<Success<Map<String, dynamic>>>());
      expect(
        (result as Success<Map<String, dynamic>>).data['bookmarked'],
        true,
      );
    });

    test(
      'treats an empty 2xx response as success when the body is ignored',
      () async {
        final client = MockClient((_) async => http.Response('', 200));
        dynamic received = 'not-called';

        final result = await putRequest<String>(
          client: client,
          baseUrl: 'https://example.test/api',
          endpoint: 'bible/marks',
          body: {'book': 'JHN', 'chapter': 1, 'verse': 1, 'bookmarked': false},
          fromJson: (item) {
            received = item;
            return 'ok';
          },
          ignoreResponseBody: true,
        );

        expect(received, isNull);
        expect(result, isA<Success<String>>());
        expect((result as Success<String>).data, 'ok');
      },
    );

    test('throws InternalException on 400 with the backend message', () async {
      final client = MockClient(
        (_) async => http.Response(
          jsonEncode({'message': 'Requête invalide'}),
          400,
        ),
      );

      await expectLater(
        putRequest<Map<String, dynamic>>(
          client: client,
          baseUrl: 'https://example.test/api',
          endpoint: 'bible/marks',
          body: const <String, dynamic>{},
          fromJson: (item) => item as Map<String, dynamic>,
        ),
        throwsA(
          isA<InternalException>().having(
            (error) => error.message,
            'message',
            'Requête invalide',
          ),
        ),
      );
    });

    test('throws NotFoundException on 404', () async {
      final client = MockClient(
        (_) async => http.Response('{"message":"Not found"}', 404),
      );

      await expectLater(
        putRequest<Map<String, dynamic>>(
          client: client,
          baseUrl: 'https://example.test/api',
          endpoint: 'bible/marks',
          body: const <String, dynamic>{},
          fromJson: (item) => item as Map<String, dynamic>,
        ),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('throws InternalException on 500', () async {
      final client = MockClient(
        (_) async => http.Response(
          jsonEncode({'error': 'Erreur serveur'}),
          500,
        ),
      );

      await expectLater(
        putRequest<Map<String, dynamic>>(
          client: client,
          baseUrl: 'https://example.test/api',
          endpoint: 'bible/marks',
          body: const <String, dynamic>{},
          fromJson: (item) => item as Map<String, dynamic>,
        ),
        throwsA(
          isA<InternalException>().having(
            (error) => error.message,
            'message',
            'Erreur serveur',
          ),
        ),
      );
    });
  });

  group('patchRequest', () {
    test('sends a JSON PATCH body and maps the response', () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response('{"id":"u1","name":"Jean"}', 200);
      });

      final result = await patchRequest<Map<String, dynamic>>(
        client: client,
        baseUrl: 'https://example.test/api',
        endpoint: 'profile',
        body: {'name': 'Jean'},
        fromJson: (item) => item as Map<String, dynamic>,
      );

      expect(captured.method, 'PATCH');
      expect(captured.url.toString(), 'https://example.test/api/profile');
      expect(jsonDecode(captured.body), {'name': 'Jean'});
      expect(result, isA<Success<Map<String, dynamic>>>());
      expect((result as Success<Map<String, dynamic>>).data['name'], 'Jean');
    });
  });

  group('deleteRequest', () {
    test('sends a JSON DELETE body and maps the response', () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response('{"subscribed":false}', 200);
      });

      final result = await deleteRequest<Map<String, dynamic>>(
        client: client,
        baseUrl: 'https://example.test/api',
        endpoint: 'subscriptions',
        body: {
          'targetType': 'intervenant',
          'targetId': '00000000-0000-0000-0000-000000000000',
        },
        fromJson: (item) => item as Map<String, dynamic>,
      );

      expect(captured.method, 'DELETE');
      expect(captured.url.toString(), 'https://example.test/api/subscriptions');
      expect(jsonDecode(captured.body), {
        'targetType': 'intervenant',
        'targetId': '00000000-0000-0000-0000-000000000000',
      });
      expect(result, isA<Success<Map<String, dynamic>>>());
      expect(
        (result as Success<Map<String, dynamic>>).data['subscribed'],
        false,
      );
    });

    test(
      'returns success with a null payload for an empty 2xx response',
      () async {
        final client = MockClient((_) async => http.Response('', 204));
        dynamic received = 'not-called';

        final result = await deleteRequest<String>(
          client: client,
          baseUrl: 'https://example.test/api',
          endpoint: 'users/u1/follow',
          fromJson: (item) {
            received = item;
            return 'ok';
          },
        );

        expect(received, isNull);
        expect(result, isA<Success<String>>());
        expect((result as Success<String>).data, 'ok');
      },
    );

    test('throws NotFoundException on 404', () async {
      final client = MockClient(
        (_) async => http.Response('{"message":"Not found"}', 404),
      );

      await expectLater(
        deleteRequest<Map<String, dynamic>>(
          client: client,
          baseUrl: 'https://example.test/api',
          endpoint: 'users/missing/follow',
          fromJson: (item) => item as Map<String, dynamic>,
        ),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  test(
    'postRequest treats an undocumented 2xx body as success when ignored',
    () async {
      final client = MockClient(
        (_) async => http.Response('{"message":"Mot de passe modifié"}', 201),
      );

      final result = await postRequest<String>(
        client: client,
        baseUrl: 'https://example.test/api',
        endpoint: 'profile/change-password',
        body: {'currentPassword': 'old', 'newPassword': 'new'},
        fromJson: (_) => 'changed',
        ignoreResponseBody: true,
      );

      expect(result, isA<Success<String>>());
      expect((result as Success<String>).data, 'changed');
    },
  );
}
