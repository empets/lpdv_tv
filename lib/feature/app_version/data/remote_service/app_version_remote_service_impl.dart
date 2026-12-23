import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/api/api_error.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/app_version/data/models/app_version_policy_model.dart';
import 'package:lpdv_tv/feature/app_version/data/remote_service/app_version_node_reader.dart';
import 'package:lpdv_tv/feature/app_version/data/remote_service/app_version_remote_service.dart';

@LazySingleton(as: AppVersionRemoteService)
class AppVersionRemoteServiceImpl implements AppVersionRemoteService {
  AppVersionRemoteServiceImpl(this._readNode);

  final AppVersionNodeReader _readNode;

  static const String _requiredVersionKey = 'requiredVersion';
  static const String _isRequiredKey = 'isRequiredToUpdate';
  static const String _latestVersionKey = 'latestVersion';
  static const String _storeUrlKey = 'storeUrl';

  @override
  Future<ApiResult<AppVersionPolicyModel>> getVersionPolicy() async {
    try {
      final node = await _readNode();
      if (node is! Map) {
        return Success(const AppVersionPolicyModel());
      }
      return Success(
        AppVersionPolicyModel(
          isRequiredToUpdate: node[_isRequiredKey] == true,
          requiredVersion: _readString(node[_requiredVersionKey]),
          latestVersion: _readString(node[_latestVersionKey]),
          storeUrl: _readString(node[_storeUrlKey]),
        ),
      );
    } catch (_) {
      return ServerError(
        ApiError(code: '503', message: 'Politique de version indisponible.'),
      );
    }
  }

  String? _readString(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
