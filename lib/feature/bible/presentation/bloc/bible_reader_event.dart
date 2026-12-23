import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_chapter.dart';

sealed class BibleReaderEvent {
  const BibleReaderEvent();
}

class LoadBibleEvent extends BibleReaderEvent {
  const LoadBibleEvent({
    this.initialBook,
    this.initialChapter,
    this.translation,
  });

  final String? initialBook;
  final int? initialChapter;
  final String? translation;
}

class SelectTranslationEvent extends BibleReaderEvent {
  const SelectTranslationEvent(this.code);

  final String code;
}

class SelectBookEvent extends BibleReaderEvent {
  const SelectBookEvent(this.book);

  final BibleBook book;
}

class SelectChapterEvent extends BibleReaderEvent {
  const SelectChapterEvent(this.chapter);

  final BibleChapter chapter;
}

class GoToPreviousChapterEvent extends BibleReaderEvent {
  const GoToPreviousChapterEvent();
}

class GoToNextChapterEvent extends BibleReaderEvent {
  const GoToNextChapterEvent();
}

class RetryBibleReaderEvent extends BibleReaderEvent {
  const RetryBibleReaderEvent();
}

class NavigateBackBibleEvent extends BibleReaderEvent {
  const NavigateBackBibleEvent();
}
