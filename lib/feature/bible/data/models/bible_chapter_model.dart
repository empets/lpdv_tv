import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/bible/domaine/entities/bible_chapter.dart';

part 'bible_chapter_model.freezed.dart';
part 'bible_chapter_model.g.dart';

/// Modèle de données d'un chapitre (OpenAPI `BibleChapter`).
@freezed
abstract class BibleChapterModel with _$BibleChapterModel {
  factory BibleChapterModel({int? chapter, int? versesCount}) =
      _BibleChapterModel;

  factory BibleChapterModel.fromJson(Map<String, dynamic> json) =>
      _$BibleChapterModelFromJson(json);

  static BibleChapter toDomain(BibleChapterModel model) {
    return BibleChapter(
      chapter: model.chapter ?? 0,
      versesCount: model.versesCount ?? 0,
    );
  }
}
