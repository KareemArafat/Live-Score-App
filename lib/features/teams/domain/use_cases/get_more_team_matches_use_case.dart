import 'package:dartz/dartz.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/teams/domain/repos/team_repo.dart';
import 'package:live_score_app/shared/entities/matches_list_entity.dart';

class GetMoreTeamMatchesUseCase {
  final TeamRepo _teamRepo;

  GetMoreTeamMatchesUseCase(this._teamRepo);

  Future<Either<Failure, MatchesListEntity>> execute({
    required String pageUrl,
  }) async {
    return await _teamRepo.getMoreTeamMatches(pageUrl: pageUrl);
  }
}
