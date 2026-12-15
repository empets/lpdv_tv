import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/library/data/models/book_model.dart';
import 'package:lpdv_tv/feature/library/data/models/library_author_model.dart';
import 'package:lpdv_tv/feature/library/data/models/signed_download_model.dart';
import 'package:lpdv_tv/feature/library/data/remote_service/library_remote_service.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/library_author.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/signed_download.dart';
import 'package:lpdv_tv/feature/library/domaine/repository/library_repository.dart';

@LazySingleton(as: LibraryRepository)
class LibraryRepositoryImpl implements LibraryRepository {
  LibraryRepositoryImpl(this._remoteService);

  final LibraryRemoteService _remoteService;

  @override
  Future<Either<Failure, List<Book>>> getBooks({
    String? format,
    bool? free,
    String? author,
    String? lang,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getBooks(
      format: format,
      free: free,
      author: author,
      lang: lang,
    ),
    mapping: (models) => models.map(BookModel.toDomain).toList(),
  );

  @override
  Future<Either<Failure, Book>> getBook(String idOrSlug, {String? lang}) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getBook(idOrSlug, lang: lang),
        mapping: BookModel.toDomain,
      );

  @override
  Future<Either<Failure, List<LibraryAuthor>>> getAuthors({String? lang}) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getAuthors(lang: lang),
        mapping: (models) =>
            models.map(LibraryAuthorEntryModel.toDomain).toList(),
      );

  @override
  Future<Either<Failure, SignedDownload>> getBookDownload(
    String id, {
    String? kind,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getBookDownload(id, kind: kind),
    mapping: SignedDownloadModel.toDomain,
  );

  @override
  Future<Either<Failure, List<Book>>> getShelf({String? lang}) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getShelf(lang: lang),
        mapping: (models) => models.map(BookModel.toDomain).toList(),
      );
}
