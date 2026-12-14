import 'package:freezed_annotation/freezed_annotation.dart';

part 'categorie_event.freezed.dart';

@freezed
abstract class CategorieContentEvent with _$CategorieContentEvent {
  factory CategorieContentEvent.fetchContent(String? idOrSlug) =
      FetchContentCategorieContentEvent;
}
