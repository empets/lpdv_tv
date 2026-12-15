import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/event.dart';
import 'package:lpdv_tv/feature/home/domaine/repository/home_repository.dart';

@lazySingleton
class GetUpcomingEventsUsecase implements UseCase<List<Event>, void> {
  GetUpcomingEventsUsecase(this.repository);

  final HomeRepository repository;

  @override
  Future<Either<Failure, List<Event>>> call(params) {
    return repository.getUpcomingEvents();
  }
}
