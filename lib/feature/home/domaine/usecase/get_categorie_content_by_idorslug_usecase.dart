import 'package:dartz/dartz.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/repository/home_repository.dart';

@lazySingleton
class GetCategoriesContentsByIdSlugUsecase implements UseCase<Content, String> {
  GetCategoriesContentsByIdSlugUsecase(this.repository);

  final HomeRepository repository;
  @override
  Future<Either<Failure, Content>> call(params) async {
    return repository.getContent(params);
  }
}
