import 'package:{{package}}/core/model/api/api_result.dart';
import 'package:{{package}}/feature/{{feature}}/data/models/item_model.dart';

abstract class ItemsRemoteService {
  Future<ApiResult<List<ItemModel>>> getItems({
    required int page,
    required int perPage,
  });
}
