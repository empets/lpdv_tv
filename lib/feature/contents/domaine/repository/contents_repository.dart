import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/search_result.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

/// Contrat du repository des contenus (catalogue + recherche).
abstract class ContentsRepository {
  Future<Either<Failure, PageContent>> getContents({
    String? type,
    String? sort,
    String? search,
    String? intervenantId,
    int page = 1,
    int perPage = 12,
    String lang = 'fr',
  });

  Future<Either<Failure, SearchResult>> search({
    required String query,
    String? type,
    int page = 1,
    int perPage = 12,
    String lang = 'fr',
  });
}
