import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/repository/library_repository.dart';

class GetShelfParams {
  const GetShelfParams({this.lang});

  final String? lang;
}

@lazySingleton
class GetShelfUsecase implements UseCase<List<Book>, GetShelfParams> {
  GetShelfUsecase(this.repository);

  final LibraryRepository repository;

  @override
  Future<Either<Failure, List<Book>>> call(GetShelfParams params) {
    return repository.getShelf(lang: params.lang);
  }
}
