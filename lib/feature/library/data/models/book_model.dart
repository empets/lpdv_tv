import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';

part 'book_model.freezed.dart';
part 'book_model.g.dart';

/// Modèle de données d'un ouvrage (schéma OpenAPI `Book`).
@freezed
abstract class BookModel with _$BookModel {
  factory BookModel({
    String? id,
    String? slug,
    String? title,
    BookTranslationsModel? translations,
    String? format,
    String? description,
    String? coverUrl,
    BookAuthorModel? author,
    double? priceCents,
    String? currency,
    bool? isFree,
    bool? hasFile,
    bool? hasSample,
    int? downloadsCount,
    String? category,
  }) = _BookModel;

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);

  static Book toDomain(BookModel model) {
    return Book(
      id: model.id.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      title: model.title.getOrEmpty(),
      format: model.format.getOrEmpty(),
      translations: model.translations != null
          ? BookTranslationsModel.toDomain(model.translations!)
          : null,
      description: model.description,
      coverUrl: model.coverUrl,
      author: model.author != null
          ? BookAuthorModel.toDomain(model.author!)
          : null,
      priceCents: model.priceCents,
      currency: model.currency,
      isFree: model.isFree,
      hasFile: model.hasFile,
      hasSample: model.hasSample,
      downloadsCount: model.downloadsCount,
      category: model.category,
    );
  }
}

@freezed
abstract class BookTranslationsModel with _$BookTranslationsModel {
  factory BookTranslationsModel({
    String? title,
    String? description,
    String? category,
  }) = _BookTranslationsModel;

  factory BookTranslationsModel.fromJson(Map<String, dynamic> json) =>
      _$BookTranslationsModelFromJson(json);

  static BookTranslations toDomain(BookTranslationsModel model) {
    return BookTranslations(
      title: model.title,
      description: model.description,
      category: model.category,
    );
  }
}

@freezed
abstract class BookAuthorModel with _$BookAuthorModel {
  factory BookAuthorModel({
    String? id,
    String? name,
    String? slug,
    BookAuthorIntervenantModel? intervenant,
  }) = _BookAuthorModel;

  factory BookAuthorModel.fromJson(Map<String, dynamic> json) =>
      _$BookAuthorModelFromJson(json);

  static BookAuthor toDomain(BookAuthorModel model) {
    return BookAuthor(
      id: model.id.getOrEmpty(),
      name: model.name.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      intervenant: model.intervenant != null
          ? BookAuthorIntervenantModel.toDomain(model.intervenant!)
          : null,
    );
  }
}

@freezed
abstract class BookAuthorIntervenantModel with _$BookAuthorIntervenantModel {
  factory BookAuthorIntervenantModel({String? slug, String? name}) =
      _BookAuthorIntervenantModel;

  factory BookAuthorIntervenantModel.fromJson(Map<String, dynamic> json) =>
      _$BookAuthorIntervenantModelFromJson(json);

  static BookAuthorIntervenant toDomain(BookAuthorIntervenantModel model) {
    return BookAuthorIntervenant(
      slug: model.slug.getOrEmpty(),
      name: model.name.getOrEmpty(),
    );
  }
}
