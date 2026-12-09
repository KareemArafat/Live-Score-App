import 'package:dartz/dartz.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/shared/entities/league_entity.dart';
import 'package:live_score_app/shared/entities/matches_list_entity.dart';
import 'package:live_score_app/features/leagues/domain/entities/league_stats_entity/league_stats_entity.dart';
import 'package:live_score_app/shared/entities/news_entity.dart';
import 'package:live_score_app/shared/entities/table_entity.dart';

abstract class LeaguesRepo {
  Future<Either<Failure, List<LeagueEntity>>> getAllLeagues();

  Future<Either<Failure, TableEntity>> getLeagueTable({
    required int leagueId,
    int? season,
  });

  Future<Either<Failure, MatchesListEntity>> getLeagueMatches({
    required int leagueId,
  });

  Future<Either<Failure, MatchesListEntity>> getMoreLeagueMatches({
    required String pageUrl,
  });

  Future<Either<Failure, LeagueStatsEntity>> getLeaguePlayersStats({
    required int leagueId,
  });

  Future<Either<Failure, List<NewsEntity>>> getLeagueNews({
    required int leagueId,
  });
}
