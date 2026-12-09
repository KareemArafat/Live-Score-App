import 'package:dartz/dartz.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/teams/domain/repos/team_repo.dart';
import 'package:live_score_app/shared/entities/team_entity.dart';

class GetTeamCompetitorUseCase {
  final TeamRepo _teamRepo;

  GetTeamCompetitorUseCase(this._teamRepo);

  Future<Either<Failure, TeamEntity>> execute({required int teamId}) {
    return _teamRepo.getCompetitor(teamId: teamId);
  }
}
