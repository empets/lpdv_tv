import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/feature_update/data/models/feature_update_model.dart';

/// Source distante de l'annonce de nouvelle fonctionnalité.
abstract class FeatureUpdateRemoteService {
  /// Annonce courante (`GET feature-updates/current`), ou `null` s'il n'y
  /// en a pas.
  Future<ApiResult<FeatureUpdateModel?>> getCurrent();
}
