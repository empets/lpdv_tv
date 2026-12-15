import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/library/data/models/book_model.dart';
import 'package:lpdv_tv/feature/library/data/models/library_author_model.dart';
import 'package:lpdv_tv/feature/library/data/models/signed_download_model.dart';
import 'package:lpdv_tv/feature/library/data/remote_service/library_remote_service.dart';

/// Appels HTTP bruts de la librairie.
///
/// Les headers (`Content-Type`, `Accept`, `Authorization`) sont posés par
/// l'intercepteur auth : aucun header n'est déclaré ici.
@LazySingleton(as: LibraryRemoteService)
class LibraryRemoteServiceImpl implements LibraryRemoteService {
  LibraryRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  String _endpoint(String path, Map<String, String> query) {
    final filtered = Map<String, String>.fromEntries(
      query.entries.where((entry) => entry.value.trim().isNotEmpty),
    );
    if (filtered.isEmpty) return path;
    return '$path?${Uri(queryParameters: filtered).query}';
  }

  @override
  Future<ApiResult<List<BookModel>>> getBooks({
    String? format,
    bool? free,
    String? author,
    String? lang,
  }) async {
    return getRequest<List<BookModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('books', {
        'format': format ?? '',
        'free': free == null ? '' : '$free',
        'author': author ?? '',
        'lang': lang ?? '',
      }),
      fromJson: (items) => (items as List)
          .map((item) => BookModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<BookModel>> getBook(String idOrSlug, {String? lang}) async {
    return getRequest<BookModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('books/$idOrSlug', {'lang': lang ?? ''}),
      fromJson: (items) => BookModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<LibraryAuthorEntryModel>>> getAuthors({
    String? lang,
  }) async {
    return getRequest<List<LibraryAuthorEntryModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('authors', {'lang': lang ?? ''}),
      fromJson: (items) => (items as List)
          .map(
            (item) =>
                LibraryAuthorEntryModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<SignedDownloadModel>> getBookDownload(
    String id, {
    String? kind,
  }) async {
    return getRequest<SignedDownloadModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('books/$id/download', {'kind': kind ?? ''}),
      fromJson: (items) =>
          SignedDownloadModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<BookModel>>> getShelf({String? lang}) async {
    return getRequest<List<BookModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('shelf', {'lang': lang ?? ''}),
      fromJson: (items) => (items as List)
          .map((item) => BookModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      isPosRequest: false,
    );
  }
}
