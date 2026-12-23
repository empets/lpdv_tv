import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:{{package}}/core/model/error/failure.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/entities/item.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/repository/items_repository.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/usecase/get_items_usecase.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;
  late GetItemsUsecase usecase;

  setUp(() {
    repository = _MockItemsRepository();
    usecase = GetItemsUsecase(repository);
  });

  test('forwards params to repository', () async {
    when(() => repository.getItems(page: 2, perPage: 5)).thenAnswer(
      (_) async => const Right(<Item>[]),
    );

    final result = await usecase(const GetItemsParams(page: 2, perPage: 5));

    expect(result, const Right<Failure, List<Item>>(<Item>[]));
    verify(() => repository.getItems(page: 2, perPage: 5)).called(1);
  });
}
