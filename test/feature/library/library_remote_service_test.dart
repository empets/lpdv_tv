import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/library/data/models/book_model.dart';
import 'package:lpdv_tv/feature/library/data/remote_service/library_remote_service_impl.dart';

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  const base = 'http://localhost:3011/api/v1';
  final book = {
    'id': '6ac6dfd4-e87d-4987-9403-e087cf5afa02',
    'slug': 'brit-l-alliance',
    'title': "BRIT - L'ALLIANCE",
    'format': 'ebook',
    'category': null,
    'description': "La révélation progressive de l'Alliance.",
    'translations': <String, dynamic>{},
    'isbn': null,
    'coverUrl': 'https://media.laparoledevie.tv/media/image/brit.jpg',
    'author': null,
    'priceCents': 2000000,
    'currency': 'XOF',
    'isPublished': true,
    'downloadsCount': 0,
    'createdAt': '2026-12-08T15:55:44.308Z',
    'updatedAt': '2026-12-08T15:56:15.475Z',
    'isFree': false,
    'hasSample': false,
    'hasFile': false,
  };

  test('GET /books sends format and lang and parses the real payload', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode([book]), 200);
    });
    final service = LibraryRemoteServiceImpl(client);

    final result = await service.getBooks(format: 'ebook', lang: 'fr');

    expect(requests.single.method, 'GET');
    expect(
      requests.single.url.toString(),
      '$base/books?format=ebook&lang=fr',
    );
    expect(result, isA<Success<List<BookModel>>>());
    final books = (result as Success<List<BookModel>>).data;
    expect(books.single.title, "BRIT - L'ALLIANCE");
    expect(books.single.format, 'ebook');
    expect(books.single.priceCents, 2000000);
    expect(books.single.currency, 'XOF');
    expect(books.single.isFree, isFalse);
  });

  test('GET /books omits format when showing every format', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode([book]), 200);
    });
    final service = LibraryRemoteServiceImpl(client);

    await service.getBooks(lang: 'fr');

    expect(requests.single.url.toString(), '$base/books?lang=fr');
  });

  test('GET /books forwards each supported format value', () async {
    for (final format in ['papier', 'ebook', 'audio']) {
      final requests = <http.Request>[];
      final client = MockClient((request) async {
        requests.add(request);
        return http.Response(jsonEncode([book]), 200);
      });
      final service = LibraryRemoteServiceImpl(client);

      await service.getBooks(format: format, lang: 'fr');

      expect(
        requests.single.url.toString(),
        '$base/books?format=$format&lang=fr',
      );
    }
  });

  test('GET /books/{idOrSlug} forwards lang and parses the book', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode(book), 200);
    });
    final service = LibraryRemoteServiceImpl(client);

    final result = await service.getBook('brit-l-alliance', lang: 'fr');

    expect(
      requests.single.url.toString(),
      '$base/books/brit-l-alliance?lang=fr',
    );
    expect(result, isA<Success<BookModel>>());
    expect((result as Success<BookModel>).data.slug, 'brit-l-alliance');
  });
}
