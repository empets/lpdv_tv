import 'package:dartz/dartz.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/respons/auth_respons.dart';
import 'package:lpdv_tv/feature/auth/domaine/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/repository/home_repository.dart';

@lazySingleton
class GetCategoriesContentsUsecase implements UseCase<PageContent, void> {
  GetCategoriesContentsUsecase(this.repository);

  final HomeRepository repository;
  @override
  Future<Either<Failure, PageContent>> call(
     params,
  ) async {
    return repository.getCategoriesContents();
  }
}
