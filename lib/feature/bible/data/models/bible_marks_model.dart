import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_verse_model.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_marks.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_search_page.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/verse_ref.dart';

part 'bible_marks_model.freezed.dart';
part 'bible_marks_model.g.dart';

/// Modèle de données d'une référence de verset (OpenAPI `VerseRef`).
@freezed
abstract class VerseRefModel with _$VerseRefModel {
  factory VerseRefModel({String? book, int? chapter, int? verse}) =
      _VerseRefModel;

  factory VerseRefModel.fromJson(Map<String, dynamic> json) =>
      _$VerseRefModelFromJson(json);

  static VerseRef toDomain(VerseRefModel model) {
    return VerseRef(
      book: model.book.getOrEmpty(),
      chapter: model.chapter ?? 0,
      verse: model.verse ?? 0,
    );
  }
}

/// Modèle de données des marque-pages (OpenAPI `BibleMarks`).
///
/// Seuls les `bookmarks` sont mappés ; `highlights` et `notes` sont ignorés.
@freezed
abstract class BibleMarksModel with _$BibleMarksModel {
  factory BibleMarksModel({List<VerseRefModel>? bookmarks}) = _BibleMarksModel;

  factory BibleMarksModel.fromJson(Map<String, dynamic> json) =>
      _$BibleMarksModelFromJson(json);

  static BibleMarks toDomain(BibleMarksModel model) {
    return BibleMarks(
      bookmarks: (model.bookmarks ?? const <VerseRefModel>[])
          .map(VerseRefModel.toDomain)
          .toList(),
    );
  }
}

/// Modèle de données de la réponse de `GET /bible/search`.
@freezed
abstract class BibleSearchResponseModel with _$BibleSearchResponseModel {
  factory BibleSearchResponseModel({
    List<BibleVerseModel>? data,
    BibleSearchMetaModel? meta,
  }) = _BibleSearchResponseModel;

  factory BibleSearchResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BibleSearchResponseModelFromJson(json);

  static BibleSearchPage toDomain(BibleSearchResponseModel model) {
    final verses = (model.data ?? const <BibleVerseModel>[])
        .map(BibleVerseModel.toDomain)
        .toList();
    return BibleSearchPage(
      verses: verses,
      total: model.meta?.total ?? verses.length,
    );
  }
}

@freezed
abstract class BibleSearchMetaModel with _$BibleSearchMetaModel {
  factory BibleSearchMetaModel({
    int? total,
    String? query,
    String? translation,
  }) = _BibleSearchMetaModel;

  factory BibleSearchMetaModel.fromJson(Map<String, dynamic> json) =>
      _$BibleSearchMetaModelFromJson(json);
}
