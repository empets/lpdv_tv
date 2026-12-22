sealed class ContentSearchEvent {
  const ContentSearchEvent();
}

class SearchContentsEvent extends ContentSearchEvent {
  const SearchContentsEvent({
    required this.query,
    this.type,
    this.page = 1,
  });

  final String query;
  final String? type;
  final int page;
}

class ChangeSearchTypeEvent extends ContentSearchEvent {
  const ChangeSearchTypeEvent(this.type);

  final String? type;
}

class ChangeSearchPageEvent extends ContentSearchEvent {
  const ChangeSearchPageEvent(this.page);

  final int page;
}
