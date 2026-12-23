import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/verse_ref.dart';

part 'bible_bookmarks_state.freezed.dart';

@freezed
abstract class BibleBookmarksState with _$BibleBookmarksState {
  factory BibleBookmarksState({
    @Default(const ApiState<List<VerseRef>>.initial())
    ApiState<List<VerseRef>> marks,
    @Default(<String>{}) Set<String> pendingKeys,
    String? actionError,
  }) = _BibleBookmarksState;
}
