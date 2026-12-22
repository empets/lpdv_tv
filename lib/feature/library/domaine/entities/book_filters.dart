enum BookFormat {
  papier('papier', 'Physique'),
  ebook('ebook', 'Ebook'),
  audio('audio', 'Audio');

  const BookFormat(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static BookFormat? fromApiValue(String? value) {
    for (final format in BookFormat.values) {
      if (format.apiValue == value) return format;
    }
    return null;
  }
}
