import 'package:equatable/equatable.dart';

import 'package:{{package}}/feature/{{feature}}/domaine/entities/item.dart';

/// Etat du BLoC items (fichier dedie).
class ItemsState extends Equatable {
  const ItemsState({
    this.items = const [],
    this.total = 0,
    this.page = 0,
    this.perPage = 20,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
  });

  final List<Item> items;
  final int total;
  final int page;
  final int perPage;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;

  bool get hasMore => items.length < total;

  ItemsState copyWith({
    List<Item>? items,
    int? total,
    int? page,
    int? perPage,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    bool clearError = false,
  }) => ItemsState(
    items: items ?? this.items,
    total: total ?? this.total,
    page: page ?? this.page,
    perPage: perPage ?? this.perPage,
    isLoading: isLoading ?? this.isLoading,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    error: clearError ? null : (error ?? this.error),
  );

  @override
  List<Object?> get props => [
    items,
    total,
    page,
    perPage,
    isLoading,
    isLoadingMore,
    error,
  ];
}
