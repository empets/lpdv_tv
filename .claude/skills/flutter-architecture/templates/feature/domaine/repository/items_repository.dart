import 'package:dartz/dartz.dart';

import 'package:{{package}}/core/model/error/failure.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/entities/item.dart';

abstract class ItemsRepository {
  Future<Either<Failure, List<Item>>> getItems({
    required int page,
    required int perPage,
  });
}
