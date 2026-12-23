import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../error/failure.dart';

/// Contrat d'un cas d'usage asynchrone.
///
/// `Params` = `EmptyRequest` quand il n'y a aucun parametre.
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class EmptyRequest extends Equatable {
  const EmptyRequest();

  @override
  List<Object> get props => [];
}

abstract class UseCaseStream<Type, Params> {
  Stream<Either<Failure, Type>> call(Params params);
}
