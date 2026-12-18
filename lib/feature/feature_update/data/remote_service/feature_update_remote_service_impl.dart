import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/feature_update/data/models/feature_update_model.dart';
import 'package:lpdv_tv/feature/feature_update/data/remote_service/feature_update_remote_service.dart';

@LazySingleton(as: FeatureUpdateRemoteService)
class FeatureUpdateRemoteServiceImpl implements FeatureUpdateRemoteService {
  FeatureUpdateRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  @override
  Future<ApiResult<FeatureUpdateModel?>> getCurrent() {
    return getRequest<FeatureUpdateModel?>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'feature-updates/current',
      isPosRequest: false,
      fromJson: (data) => data == null
          ? null
          : FeatureUpdateModel.fromJson(data as Map<String, dynamic>),
    );
  }
}
