sealed class LibraryBrowseEvent {
  const LibraryBrowseEvent();
}

class FetchLibraryBooksEvent extends LibraryBrowseEvent {
  const FetchLibraryBooksEvent({this.format});

  final String? format;
}

class ChangeLibraryFormatEvent extends LibraryBrowseEvent {
  const ChangeLibraryFormatEvent(this.format);

  final String? format;
}

class ChangeLibrarySearchEvent extends LibraryBrowseEvent {
  const ChangeLibrarySearchEvent(this.query);

  final String query;
}
