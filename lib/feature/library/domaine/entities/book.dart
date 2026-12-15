import 'package:freezed_annotation/freezed_annotation.dart';

part 'book.freezed.dart';
part 'book.g.dart';

/// Auteur d'un ouvrage de la librairie (tel qu'exposé dans `Book.author`).
@freezed
abstract class BookAuthor with _$BookAuthor {
  factory BookAuthor({
    required String id,
    required String name,
    required String slug,
    BookAuthorIntervenant? intervenant,
  }) = _BookAuthor;

  factory BookAuthor.fromJson(Map<String, dynamic> json) =>
      _$BookAuthorFromJson(json);
}

@freezed
abstract class BookAuthorIntervenant with _$BookAuthorIntervenant {
  factory BookAuthorIntervenant({required String slug, required String name}) =
      _BookAuthorIntervenant;

  factory BookAuthorIntervenant.fromJson(Map<String, dynamic> json) =>
      _$BookAuthorIntervenantFromJson(json);
}

@freezed
abstract class BookTranslations with _$BookTranslations {
  factory BookTranslations({
    String? title,
    String? description,
    String? category,
  }) = _BookTranslations;

  factory BookTranslations.fromJson(Map<String, dynamic> json) =>
      _$BookTranslationsFromJson(json);
}

/// Entité domaine d'un ouvrage de la librairie (schéma OpenAPI `Book`).
@freezed
abstract class Book with _$Book {
  factory Book({
    required String id,
    required String slug,
    required String title,
    required String format,
    BookTranslations? translations,
    String? description,
    String? coverUrl,
    BookAuthor? author,
    double? priceCents,
    String? currency,
    bool? isFree,
    bool? hasFile,
    bool? hasSample,
    int? downloadsCount,
    String? category,
  }) = _Book;

  factory Book.fromJson(Map<String, dynamic> json) => _$BookFromJson(json);
}
