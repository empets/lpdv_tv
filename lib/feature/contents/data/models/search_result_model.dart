import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/search_result.dart';

part 'search_result_model.freezed.dart';
part 'search_result_model.g.dart';

@freezed
abstract class SearchHitModel with _$SearchHitModel {
  factory SearchHitModel({
    String? id,
    String? title,
    String? type,
    String? categoryId,
    String? intervenantId,
    int? publishedAt,
  }) = _SearchHitModel;

  factory SearchHitModel.fromJson(Map<String, dynamic> json) =>
      _$SearchHitModelFromJson(json);

  static SearchHit toDomain(SearchHitModel model) {
    return SearchHit(
      id: model.id.getOrEmpty(),
      title: model.title.getOrEmpty(),
      type: model.type.getOrEmpty(),
      categoryId: model.categoryId,
      intervenantId: model.intervenantId,
      publishedAt: model.publishedAt,
    );
  }
}

@freezed
abstract class SearchMetaModel with _$SearchMetaModel {
  factory SearchMetaModel({
    int? total,
    int? page,
    int? perPage,
    String? query,
  }) = _SearchMetaModel;

  factory SearchMetaModel.fromJson(Map<String, dynamic> json) =>
      _$SearchMetaModelFromJson(json);

  static SearchMeta toDomain(SearchMetaModel model) {
    return SearchMeta(
      total: model.total ?? 0,
      page: model.page ?? 1,
      perPage: model.perPage ?? 0,
      query: model.query.getOrEmpty(),
    );
  }
}

@freezed
abstract class SearchResultModel with _$SearchResultModel {
  factory SearchResultModel({
    required List<SearchHitModel> data,
    required SearchMetaModel meta,
  }) = _SearchResultModel;

  factory SearchResultModel.fromJson(Map<String, dynamic> json) =>
      _$SearchResultModelFromJson(json);

  static SearchResult toDomain(SearchResultModel model) {
    return SearchResult(
      data: model.data.map(SearchHitModel.toDomain).toList(),
      meta: SearchMetaModel.toDomain(model.meta),
    );
  }
}
