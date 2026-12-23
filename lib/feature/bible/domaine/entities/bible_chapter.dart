import 'package:freezed_annotation/freezed_annotation.dart';

part 'bible_chapter.freezed.dart';
part 'bible_chapter.g.dart';

/// Chapitre d'un livre biblique (schéma OpenAPI `BibleChapter`).
@freezed
abstract class BibleChapter with _$BibleChapter {
  factory BibleChapter({
    required int chapter,
    @Default(0) int versesCount,
  }) = _BibleChapter;

  factory BibleChapter.fromJson(Map<String, dynamic> json) =>
      _$BibleChapterFromJson(json);
}
