import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/library_author.dart';

part 'library_author_model.freezed.dart';
part 'library_author_model.g.dart';

/// Modèle d'un auteur de la librairie (`GET /authors`).
@freezed
abstract class LibraryAuthorEntryModel with _$LibraryAuthorEntryModel {
  factory LibraryAuthorEntryModel({
    String? id,
    String? name,
    String? slug,
    String? bio,
    String? photoUrl,
    int? booksCount,
  }) = _LibraryAuthorEntryModel;

  factory LibraryAuthorEntryModel.fromJson(Map<String, dynamic> json) =>
      _$LibraryAuthorEntryModelFromJson(json);

  static LibraryAuthor toDomain(LibraryAuthorEntryModel model) {
    return LibraryAuthor(
      id: model.id.getOrEmpty(),
      name: model.name.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      bio: model.bio,
      photoUrl: model.photoUrl,
      booksCount: model.booksCount,
    );
  }
}
