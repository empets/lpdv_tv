import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/repository/library_repository.dart';

class GetBookParams {
  const GetBookParams({required this.idOrSlug, this.lang});

  final String idOrSlug;
  final String? lang;
}

@lazySingleton
class GetBookUsecase implements UseCase<Book, GetBookParams> {
  GetBookUsecase(this.repository);

  final LibraryRepository repository;

  @override
  Future<Either<Failure, Book>> call(GetBookParams params) {
    return repository.getBook(params.idOrSlug, lang: params.lang);
  }
}
