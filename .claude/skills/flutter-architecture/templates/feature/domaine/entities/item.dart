import 'package:freezed_annotation/freezed_annotation.dart';

part 'item.freezed.dart';

/// Entite du domaine : aucune dependance Flutter, aucun champ d'affichage.
@freezed
abstract class Item with _$Item {
  factory Item({
    required String id,
    required String title,
  }) = _Item;
}
