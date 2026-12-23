import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/bible/domaine/entities/verse_ref.dart';

part 'bible_marks.freezed.dart';
part 'bible_marks.g.dart';

/// Marque-pages bibliques de l'utilisateur (schéma OpenAPI `BibleMarks`).
@freezed
abstract class BibleMarks with _$BibleMarks {
  factory BibleMarks({
    @Default(<VerseRef>[]) List<VerseRef> bookmarks,
  }) = _BibleMarks;

  factory BibleMarks.fromJson(Map<String, dynamic> json) =>
      _$BibleMarksFromJson(json);
}
