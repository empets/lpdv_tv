import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/repository/home_repository.dart';

@lazySingleton
class GetEmissionsUsecase implements UseCase<List<Emission>, void> {
  GetEmissionsUsecase(this.repository);

  final HomeRepository repository;

  @override
  Future<Either<Failure, List<Emission>>> call(params) {
    return repository.getEmissions();
  }
}
