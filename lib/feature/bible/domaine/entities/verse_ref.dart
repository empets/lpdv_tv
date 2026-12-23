import 'package:freezed_annotation/freezed_annotation.dart';

part 'verse_ref.freezed.dart';
part 'verse_ref.g.dart';

/// Référence d'un verset (schéma OpenAPI `VerseRef`).
@freezed
abstract class VerseRef with _$VerseRef {
  factory VerseRef({
    required String book,
    required int chapter,
    required int verse,
  }) = _VerseRef;

  factory VerseRef.fromJson(Map<String, dynamic> json) =>
      _$VerseRefFromJson(json);
}

extension VerseRefX on VerseRef {
  /// Clé stable pour repérer un verset marqué.
  String get key => '$book:$chapter:$verse';

  /// Référence courte affichable (ex. `JHN 3:16`).
  String get reference => '$book $chapter:$verse';
}
