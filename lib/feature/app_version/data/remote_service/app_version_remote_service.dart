import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/app_version/data/models/app_version_policy_model.dart';

/// Source distante de la politique de version de l'application.
abstract class AppVersionRemoteService {
  /// Politique lue dans `app_config/version_control`.
  Future<ApiResult<AppVersionPolicyModel>> getVersionPolicy();
}
