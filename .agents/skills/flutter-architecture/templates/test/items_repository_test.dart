import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:{{package}}/core/model/api/api_error.dart';
import 'package:{{package}}/core/model/api/api_result.dart';
import 'package:{{package}}/core/model/error/exception.dart';
import 'package:{{package}}/core/model/error/failure.dart';
import 'package:{{package}}/feature/{{feature}}/data/models/item_model.dart';
import 'package:{{package}}/feature/{{feature}}/data/remote_service/items_remote_service.dart';
import 'package:{{package}}/feature/{{feature}}/data/repository/items_repository_impl.dart';

class _MockItemsRemoteService extends Mock implements ItemsRemoteService {}

void main() {
  late _MockItemsRemoteService remoteService;
  late ItemsRepositoryImpl repository;

  setUp(() {
    remoteService = _MockItemsRemoteService();
    repository = ItemsRepositoryImpl(remoteService);
  });

  test('maps Success to Right domain entities', () async {
    when(() => remoteService.getItems(page: 1, perPage: 20)).thenAnswer(
      (_) async => Success(const [ItemModel(id: '1', title: 'Item 1')]),
    );

    final result = await repository.getItems(page: 1, perPage: 20);

    expect(
      result,
      isA<Right<Failure, dynamic>>().having(
        (r) => (r.value.single as dynamic).title,
        'title',
        'Item 1',
      ),
    );
  });

  test('maps ServerError to Left ServerFailure', () async {
    when(() => remoteService.getItems(page: 1, perPage: 20)).thenAnswer(
      (_) async =>
          ServerError(ApiError(code: '422', message: 'Invalide')),
    );

    final result = await repository.getItems(page: 1, perPage: 20);

    expect(
      result,
      isA<Left<Failure, dynamic>>().having(
        (l) => (l.value as Failure).message,
        'message',
        'Invalide',
      ),
    );
  });

  test('maps NotFoundException to Left NotFoundFailure', () async {
    when(() => remoteService.getItems(page: 1, perPage: 20))
        .thenThrow(NotFoundException());

    final result = await repository.getItems(page: 1, perPage: 20);

    expect(
      result,
      isA<Left<Failure, dynamic>>().having(
        (l) => l.value,
        'failure',
        isA<NotFoundFailure>(),
      ),
    );
  });
}
