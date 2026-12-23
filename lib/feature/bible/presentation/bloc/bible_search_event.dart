sealed class BibleSearchEvent {
  const BibleSearchEvent();
}

class SubmitBibleSearchEvent extends BibleSearchEvent {
  const SubmitBibleSearchEvent(this.query, {this.translation});

  final String query;
  final String? translation;
}

class LoadMoreBibleSearchEvent extends BibleSearchEvent {
  const LoadMoreBibleSearchEvent();
}

class RetryBibleSearchEvent extends BibleSearchEvent {
  const RetryBibleSearchEvent();
}
