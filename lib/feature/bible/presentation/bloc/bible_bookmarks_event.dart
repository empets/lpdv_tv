sealed class BibleBookmarksEvent {
  const BibleBookmarksEvent();
}

class LoadBibleMarksEvent extends BibleBookmarksEvent {
  const LoadBibleMarksEvent();
}

class ToggleBibleMarkEvent extends BibleBookmarksEvent {
  const ToggleBibleMarkEvent({
    required this.book,
    required this.chapter,
    required this.verse,
  });

  final String book;
  final int chapter;
  final int verse;
}
