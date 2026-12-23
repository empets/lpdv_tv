import 'package:freezed_annotation/freezed_annotation.dart';

import '../error/failure.dart';

part 'api_state.freezed.dart';

/// Etat generique pour les BLoC CRUD simples.
/// Pour les ecrans complexes, preferer un state dedie par feature.
@freezed
sealed class ApiState<T> with _$ApiState<T> {
  const factory ApiState.initial() = _Initial<T>;
  const factory ApiState.load() = _Load<T>;
  const factory ApiState.success(
    T data, {
    bool? refresh,
    @Default(true) bool hasReachedMax,
    @Default(0) int page,
    String? error,
  }) = _Success<T>;
  const factory ApiState.failed([String? message, Failure? errorType]) =
      _Failed<T>;
}
