import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:{{package}}/feature/{{feature}}/domaine/entities/item.dart';

part 'item_model.freezed.dart';
part 'item_model.g.dart';

@freezed
abstract class ItemModel with _$ItemModel {
  const factory ItemModel({
    required String id,
    required String title,
  }) = _ItemModel;

  factory ItemModel.fromJson(Map<String, dynamic> json) =>
      _$ItemModelFromJson(json);
}

extension ItemModelMapper on ItemModel {
  Item toDomain() => Item(id: id, title: title);
}
