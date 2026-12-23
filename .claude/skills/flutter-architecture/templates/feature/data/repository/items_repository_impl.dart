import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:{{package}}/core/model/api/request_handler/request_handler.dart';
import 'package:{{package}}/core/model/error/failure.dart';
import 'package:{{package}}/feature/{{feature}}/data/remote_service/items_remote_service.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/entities/item.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/repository/items_repository.dart';

@LazySingleton(as: ItemsRepository)
class ItemsRepositoryImpl implements ItemsRepository {
  ItemsRepositoryImpl(this._remoteService);

  final ItemsRemoteService _remoteService;

  @override
  Future<Either<Failure, List<Item>>> getItems({
    required int page,
    required int perPage,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getItems(page: page, perPage: perPage),
    mapping: (models) =>
        models.map((model) => model.toDomain()).toList(growable: false),
  );
}
