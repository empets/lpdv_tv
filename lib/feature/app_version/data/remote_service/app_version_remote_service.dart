import 'package:lpdv_tv/core/model/api/api_result.dart';

/// Source distante de la version minimale de l'application.
abstract class AppVersionRemoteService {
  /// Valeur brute de `minimumVersion`, ou `null` si elle est absente.
  Future<ApiResult<String?>> getMinimumVersion();
}
