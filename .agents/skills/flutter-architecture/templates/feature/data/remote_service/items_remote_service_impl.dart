import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:{{package}}/config/env.dart';
import 'package:{{package}}/core/model/api/api_result.dart';
import 'package:{{package}}/core/model/api/request_handler/api_request.dart';
import 'package:{{package}}/feature/{{feature}}/data/models/item_model.dart';
import 'package:{{package}}/feature/{{feature}}/data/remote_service/items_remote_service.dart';

/// HTTP + parsing uniquement. Aucun header ici (AuthInterceptor s'en charge).
@LazySingleton(as: ItemsRemoteService)
class ItemsRemoteServiceImpl implements ItemsRemoteService {
  ItemsRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  @override
  Future<ApiResult<List<ItemModel>>> getItems({
    required int page,
    required int perPage,
  }) => getRequest<List<ItemModel>>(
    client: httpClient,
    baseUrl: AppConfig.baseUrl,
    endpoint: 'items?page=$page&perPage=$perPage',
    fromJson: (json) => (json as List)
        .map((e) => ItemModel.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    isPosRequest: false,
  );
}
