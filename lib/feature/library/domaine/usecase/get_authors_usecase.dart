import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/library_author.dart';
import 'package:lpdv_tv/feature/library/domaine/repository/library_repository.dart';

class GetAuthorsParams {
  const GetAuthorsParams({this.lang});

  final String? lang;
}

@lazySingleton
class GetAuthorsUsecase
    implements UseCase<List<LibraryAuthor>, GetAuthorsParams> {
  GetAuthorsUsecase(this.repository);

  final LibraryRepository repository;

  @override
  Future<Either<Failure, List<LibraryAuthor>>> call(GetAuthorsParams params) {
    return repository.getAuthors(lang: params.lang);
  }
}
