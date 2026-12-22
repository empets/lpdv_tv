import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_result.freezed.dart';

/// Résultat unitaire de la recherche globale (`GET /search`, schéma `SearchHit`).
@freezed
abstract class SearchHit with _$SearchHit {
  factory SearchHit({
    required String id,
    required String title,
    required String type,
    String? categoryId,
    String? intervenantId,
    int? publishedAt,
  }) = _SearchHit;
}

/// Métadonnées de pagination retournées par `GET /search`.
@freezed
abstract class SearchMeta with _$SearchMeta {
  factory SearchMeta({
    required int total,
    required int page,
    required int perPage,
    required String query,
  }) = _SearchMeta;
}

/// Réponse paginée de la recherche globale.
@freezed
abstract class SearchResult with _$SearchResult {
  factory SearchResult({
    required List<SearchHit> data,
    required SearchMeta meta,
  }) = _SearchResult;
}
