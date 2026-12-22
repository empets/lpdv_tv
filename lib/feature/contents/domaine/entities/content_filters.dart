enum ContentType {
  video('video', 'Vidéos'),
  audio('audio', 'Audio'),
  article('article', 'Articles');

  const ContentType(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static ContentType? fromApiValue(String? value) {
    for (final type in ContentType.values) {
      if (type.apiValue == value) return type;
    }
    return null;
  }
}

enum ContentSort {
  recent('recent', 'Récents'),
  popular('popular', 'Plus vus'),
  title('title', 'Titre');

  const ContentSort(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static ContentSort? fromApiValue(String? value) {
    for (final sort in ContentSort.values) {
      if (sort.apiValue == value) return sort;
    }
    return null;
  }
}
