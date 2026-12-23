import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_chapter.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';

part 'bible_reader_state.freezed.dart';

@freezed
abstract class BibleReaderState with _$BibleReaderState {
  factory BibleReaderState({
    @Default(const ApiState<List<BibleTranslation>>.initial())
    ApiState<List<BibleTranslation>> translations,
    @Default(const ApiState<List<BibleBook>>.initial())
    ApiState<List<BibleBook>> books,
    @Default(const ApiState<List<BibleChapter>>.initial())
    ApiState<List<BibleChapter>> chapters,
    @Default(const ApiState<List<BibleVerse>>.initial())
    ApiState<List<BibleVerse>> verses,
    BibleTranslation? selectedTranslation,
    BibleBook? selectedBook,
    BibleChapter? selectedChapter,
  }) = _BibleReaderState;
}
