import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:{{package}}/core/model/error/failure.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/entities/item.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/repository/items_repository.dart';
import 'package:{{package}}/feature/{{feature}}/domaine/usecase/get_items_usecase.dart';
import 'package:{{package}}/feature/{{feature}}/presentation/bloc/items_bloc.dart';
import 'package:{{package}}/feature/{{feature}}/presentation/bloc/items_event.dart';
import 'package:{{package}}/feature/{{feature}}/presentation/bloc/items_state.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;

  setUp(() => repository = _MockItemsRepository());

  ItemsBloc createBloc() => ItemsBloc(getItems: GetItemsUsecase(repository));

  blocTest<ItemsBloc, ItemsState>(
    'loads items and clears loading',
    build: () {
      when(() => repository.getItems(page: 1, perPage: 20)).thenAnswer(
        (_) async => const Right([Item(id: '1', title: 'Item 1')]),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const ItemsLoadRequested()),
    expect: () => [
      isA<ItemsState>().having((s) => s.isLoading, 'loading', true),
      isA<ItemsState>()
          .having((s) => s.isLoading, 'loading', false)
          .having((s) => s.items.single.title, 'title', 'Item 1'),
    ],
  );

  blocTest<ItemsBloc, ItemsState>(
    'reports a failure without hiding existing items',
    build: () {
      when(() => repository.getItems(page: 1, perPage: 20)).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Reseau indisponible')),
      );
      return createBloc();
    },
    seed: () => const ItemsState(
      items: [Item(id: '1', title: 'Item 1')],
      page: 1,
      total: 1,
    ),
    act: (bloc) => bloc.add(const ItemsLoadRequested()),
    expect: () => [
      isA<ItemsState>().having((s) => s.isLoading, 'loading', true),
      isA<ItemsState>()
          .having((s) => s.items.length, 'count', 1)
          .having((s) => s.error, 'error', 'Reseau indisponible'),
    ],
  );
}
