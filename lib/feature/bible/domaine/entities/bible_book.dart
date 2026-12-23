import 'package:freezed_annotation/freezed_annotation.dart';

part 'bible_book.freezed.dart';
part 'bible_book.g.dart';

/// Livre biblique du catalogue canonique (schéma OpenAPI `BibleBook`).
@freezed
abstract class BibleBook with _$BibleBook {
  factory BibleBook({
    required String book,
    @Default(0) int bookOrder,
    @Default(0) int versesCount,
    String? code,
    String? name,
    String? abbr,
    int? order,
    String? testament,
    String? section,
    String? sectionCode,
    int? chapters,
  }) = _BibleBook;

  factory BibleBook.fromJson(Map<String, dynamic> json) =>
      _$BibleBookFromJson(json);
}

extension BibleBookX on BibleBook {
  /// Nom lisible du livre, avec repli sur le code puis l'identifiant brut.
  String get displayName {
    final label = name?.trim();
    if (label != null && label.isNotEmpty) return label;
    final fallbackCode = code?.trim();
    if (fallbackCode != null && fallbackCode.isNotEmpty) return fallbackCode;
    return book;
  }
}
