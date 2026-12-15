import 'package:freezed_annotation/freezed_annotation.dart';

part 'library_author.freezed.dart';
part 'library_author.g.dart';

/// Auteur de la librairie renvoyé par `GET /authors`.
@freezed
abstract class LibraryAuthor with _$LibraryAuthor {
  factory LibraryAuthor({
    required String id,
    required String name,
    required String slug,
    String? bio,
    String? photoUrl,
    int? booksCount,
  }) = _LibraryAuthor;

  factory LibraryAuthor.fromJson(Map<String, dynamic> json) =>
      _$LibraryAuthorFromJson(json);
}
