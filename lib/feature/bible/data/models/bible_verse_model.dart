import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';

part 'bible_verse_model.freezed.dart';
part 'bible_verse_model.g.dart';

/// Modèle de données d'un verset (OpenAPI `BibleVerse`).
@freezed
abstract class BibleVerseModel with _$BibleVerseModel {
  factory BibleVerseModel({
    String? id,
    String? translationCode,
    String? book,
    String? bookCode,
    int? bookOrder,
    int? chapter,
    int? verse,
    String? text,
  }) = _BibleVerseModel;

  factory BibleVerseModel.fromJson(Map<String, dynamic> json) =>
      _$BibleVerseModelFromJson(json);

  /// Parse la réponse de `GET /bible/{book}/{chapter}` quelle que soit sa
  /// forme : tableau brut de versets ou enveloppe `{ data: [...] }`.
  static List<BibleVerseModel> listFromJson(dynamic items) {
    final dynamic raw = items is Map<String, dynamic> ? items['data'] : items;
    if (raw is! List) {
      throw const FormatException('Réponse de versets invalide');
    }
    return raw
        .map(
          (item) => BibleVerseModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  static BibleVerse toDomain(BibleVerseModel model) {
    return BibleVerse(
      id: model.id.getOrEmpty(),
      translationCode: model.translationCode.getOrEmpty(),
      book: model.book.getOrEmpty(),
      bookOrder: model.bookOrder ?? 0,
      chapter: model.chapter ?? 0,
      verse: model.verse ?? 0,
      text: model.text.getOrEmpty(),
      bookCode: model.bookCode,
    );
  }
}
