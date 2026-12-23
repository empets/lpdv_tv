import 'package:freezed_annotation/freezed_annotation.dart';

part 'bible_verse.freezed.dart';
part 'bible_verse.g.dart';

/// Verset biblique (schéma OpenAPI `BibleVerse`).
@freezed
abstract class BibleVerse with _$BibleVerse {
  factory BibleVerse({
    required String id,
    required String translationCode,
    required String book,
    required int chapter,
    required int verse,
    required String text,
    @Default(0) int bookOrder,
    String? bookCode,
  }) = _BibleVerse;

  factory BibleVerse.fromJson(Map<String, dynamic> json) =>
      _$BibleVerseFromJson(json);
}

extension BibleVerseX on BibleVerse {
  /// Référence courte affichable (ex. `Jean 3:16`).
  String get reference => '$book $chapter:$verse';

  /// Identifiant de livre attendu par les endpoints d'écriture (ex. `JHN`).
  String get bookKey {
    final code = bookCode?.trim();
    if (code != null && code.isNotEmpty) return code;
    return book;
  }
}
