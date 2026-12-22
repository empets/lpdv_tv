sealed class ContentsCatalogEvent {
  const ContentsCatalogEvent();
}

class FetchContentsEvent extends ContentsCatalogEvent {
  const FetchContentsEvent({this.type, this.sort, this.page = 1});

  final String? type;
  final String? sort;
  final int page;
}

class ChangeContentsTypeEvent extends ContentsCatalogEvent {
  const ChangeContentsTypeEvent(this.type);

  final String? type;
}

class ChangeContentsSortEvent extends ContentsCatalogEvent {
  const ChangeContentsSortEvent(this.sort);

  final String sort;
}

class ChangeContentsPageEvent extends ContentsCatalogEvent {
  const ChangeContentsPageEvent(this.page);

  final int page;
}
