// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SearchHitModel _$SearchHitModelFromJson(Map<String, dynamic> json) =>
    _SearchHitModel(
      id: json['id'] as String?,
      title: json['title'] as String?,
      type: json['type'] as String?,
      categoryId: json['categoryId'] as String?,
      intervenantId: json['intervenantId'] as String?,
      publishedAt: (json['publishedAt'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SearchHitModelToJson(_SearchHitModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'categoryId': instance.categoryId,
      'intervenantId': instance.intervenantId,
      'publishedAt': instance.publishedAt,
    };

_SearchMetaModel _$SearchMetaModelFromJson(Map<String, dynamic> json) =>
    _SearchMetaModel(
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      perPage: (json['perPage'] as num?)?.toInt(),
      query: json['query'] as String?,
    );

Map<String, dynamic> _$SearchMetaModelToJson(_SearchMetaModel instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'perPage': instance.perPage,
      'query': instance.query,
    };

_SearchResultModel _$SearchResultModelFromJson(Map<String, dynamic> json) =>
    _SearchResultModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => SearchHitModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: SearchMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SearchResultModelToJson(_SearchResultModel instance) =>
    <String, dynamic>{'data': instance.data, 'meta': instance.meta};
