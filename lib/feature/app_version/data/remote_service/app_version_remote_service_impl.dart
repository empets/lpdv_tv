import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/api/api_error.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/app_version/data/remote_service/app_version_node_reader.dart';
import 'package:lpdv_tv/feature/app_version/data/remote_service/app_version_remote_service.dart';

@LazySingleton(as: AppVersionRemoteService)
class AppVersionRemoteServiceImpl implements AppVersionRemoteService {
  AppVersionRemoteServiceImpl(this._readNode);

  final AppVersionNodeReader _readNode;

  static const String _requiredVersionKey = 'requiredVersion';
  static const String _isRequiredKey = 'isRequiredToUpdate';

  @override
  Future<ApiResult<String?>> getMinimumVersion() async {
    try {
      final node = await _readNode();
      if (node is! Map || node[_isRequiredKey] != true) {
        return Success(null);
      }
      final value = node[_requiredVersionKey];
      if (value is! String || value.trim().isEmpty) {
        return Success(null);
      }
      return Success(value.trim());
    } catch (_) {
      return ServerError(
        ApiError(code: '503', message: 'Version minimale indisponible.'),
      );
    }
  }
}
