import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';

part 'bible_search_state.freezed.dart';

@freezed
abstract class BibleSearchState with _$BibleSearchState {
  factory BibleSearchState({
    @Default('') String query,
    @Default(const ApiState<List<BibleVerse>>.initial())
    ApiState<List<BibleVerse>> results,
    @Default(0) int total,
    @Default(0) int page,
    @Default(false) bool isLoadingMore,
    String? loadMoreError,
  }) = _BibleSearchState;
}
