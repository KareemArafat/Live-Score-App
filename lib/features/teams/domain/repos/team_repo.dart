import 'package:dartz/dartz.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/teams/domain/entities/squad_entity.dart';
import 'package:live_score_app/shared/entities/matches_list_entity.dart';
import 'package:live_score_app/shared/entities/table_entity.dart';
import 'package:live_score_app/shared/entities/news_entity.dart';
import 'package:live_score_app/shared/entities/team_entity.dart';

abstract class TeamRepo {
  Future<Either<Failure, SquadEntity>> getTeamSquad({required int teamId});

  Future<Either<Failure, MatchesListEntity>> getTeamMatches({
    required int teamId,
  });

  Future<Either<Failure, MatchesListEntity>> getMoreTeamMatches({
    required String pageUrl,
  });

  Future<Either<Failure, TableEntity>> getTeamStanding({
    required int teamId,
    required int? leagueId,
  });

  Future<Either<Failure, List<NewsEntity>>> getTeamNews({required int teamId});

  Future<Either<Failure, TeamEntity>> getCompetitor({required int teamId});
}
