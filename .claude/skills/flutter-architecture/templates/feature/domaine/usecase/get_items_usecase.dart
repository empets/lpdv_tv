import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:{{package}}/core/model/error/failure.dart';
import 'package:{{package}}/core/model/usercase/usercase.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/entities/item.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/repository/items_repository.dart';

class GetItemsParams {
  const GetItemsParams({this.page = 1, this.perPage = 20});

  final int page;
  final int perPage;
}

@lazySingleton
class GetItemsUsecase implements UseCase<List<Item>, GetItemsParams> {
  GetItemsUsecase(this.repository);

  final ItemsRepository repository;

  @override
  Future<Either<Failure, List<Item>>> call(GetItemsParams params) =>
      repository.getItems(page: params.page, perPage: params.perPage);
}
