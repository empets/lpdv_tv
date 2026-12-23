import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';

part 'bible_search_page.freezed.dart';

/// Page de résultats de `GET /bible/search`.
@freezed
abstract class BibleSearchPage with _$BibleSearchPage {
  factory BibleSearchPage({
    @Default(<BibleVerse>[]) List<BibleVerse> verses,
    @Default(0) int total,
  }) = _BibleSearchPage;
}
