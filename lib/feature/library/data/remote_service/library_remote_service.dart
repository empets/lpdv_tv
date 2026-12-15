import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/library/data/models/book_model.dart';
import 'package:lpdv_tv/feature/library/data/models/library_author_model.dart';
import 'package:lpdv_tv/feature/library/data/models/signed_download_model.dart';

/// Appels HTTP bruts de la librairie.
abstract class LibraryRemoteService {
  /// `GET /books`.
  Future<ApiResult<List<BookModel>>> getBooks({
    String? format,
    bool? free,
    String? author,
    String? lang,
  });

  /// `GET /books/{idOrSlug}`.
  Future<ApiResult<BookModel>> getBook(String idOrSlug, {String? lang});

  /// `GET /authors`.
  Future<ApiResult<List<LibraryAuthorEntryModel>>> getAuthors({String? lang});

  /// `GET /books/{id}/download`.
  Future<ApiResult<SignedDownloadModel>> getBookDownload(
    String id, {
    String? kind,
  });

  /// `GET /shelf`.
  Future<ApiResult<List<BookModel>>> getShelf({String? lang});
}
