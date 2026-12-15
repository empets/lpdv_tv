import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/library_author.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/signed_download.dart';

/// Contrat du repository de la librairie.
abstract class LibraryRepository {
  /// Catalogue public des ouvrages (`GET /books`).
  Future<Either<Failure, List<Book>>> getBooks({
    String? format,
    bool? free,
    String? author,
    String? lang,
  });

  /// Détail d'un ouvrage par id ou slug (`GET /books/{idOrSlug}`).
  Future<Either<Failure, Book>> getBook(String idOrSlug, {String? lang});

  /// Liste des auteurs de la librairie (`GET /authors`).
  Future<Either<Failure, List<LibraryAuthor>>> getAuthors({String? lang});

  /// Lien signé de téléchargement d'un ouvrage (`GET /books/{id}/download`).
  Future<Either<Failure, SignedDownload>> getBookDownload(
    String id, {
    String? kind,
  });

  /// Étagère personnelle de l'utilisateur connecté (`GET /shelf`).
  Future<Either<Failure, List<Book>>> getShelf({String? lang});
}
