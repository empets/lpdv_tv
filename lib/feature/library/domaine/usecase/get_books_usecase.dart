import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/repository/library_repository.dart';

class GetBooksParams {
  const GetBooksParams({this.format, this.free, this.author, this.lang});

  final String? format;
  final bool? free;
  final String? author;
  final String? lang;
}

@lazySingleton
class GetBooksUsecase implements UseCase<List<Book>, GetBooksParams> {
  GetBooksUsecase(this.repository);

  final LibraryRepository repository;

  @override
  Future<Either<Failure, List<Book>>> call(GetBooksParams params) {
    return repository.getBooks(
      format: params.format,
      free: params.free,
      author: params.author,
      lang: params.lang,
    );
  }
}
