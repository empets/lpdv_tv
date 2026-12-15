import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

class SearchMembersParams {
  const SearchMembersParams({required this.query});

  final String query;
}

@lazySingleton
class SearchMembersUsecase
    implements UseCase<List<ProfileSummary>, SearchMembersParams> {
  SearchMembersUsecase(this.repository);

  final ProfileRepository repository;

  @override
  Future<Either<Failure, List<ProfileSummary>>> call(
    SearchMembersParams params,
  ) {
    return repository.searchMembers(params.query);
  }
}
