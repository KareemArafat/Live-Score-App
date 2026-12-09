import 'package:dartz/dartz.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/teams/domain/repos/team_repo.dart';
import 'package:live_score_app/shared/entities/matches_list_entity.dart';

class GetTeamMatchesUseCase {
  final TeamRepo _teamRepo;

  GetTeamMatchesUseCase(this._teamRepo);

  Future<Either<Failure, MatchesListEntity>> execute({required int teamId}) {
    return _teamRepo.getTeamMatches(teamId: teamId);
  }
}
