import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/core/api/api_service.dart';
import 'package:live_score_app/features/teams/data/models/squad_model/squad_model.dart';
import 'package:live_score_app/shard/models/matches_list_model/matches_list_model.dart';
import 'package:live_score_app/shard/models/table_model.dart/table_model.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/shard/entities/team_entity.dart';
import 'package:live_score_app/shard/models/news_model/news_model.dart';

abstract class TeamRemoteDataSource {
  Future<SquadModel> getSquadPlayers({required int teamId});
  Future<MatchesListModel> getTeamMatches({required int teamId});
  Future<MatchesListModel> getMoreTeamMatches({required String pageUrl});
  Future<TableModel> getTeamStanding({
    required int teamId,
    required int? leagueId,
  });
  Future<NewsModel> getTeamNews({required int teamId});
  Future<TeamEntity> getCompetitor({required int teamId});
}

class TeamRemoteDataSourceImpl extends TeamRemoteDataSource {
  final ApiServices _apiServices;
  TeamRemoteDataSourceImpl(this._apiServices);

  @override
  Future<SquadModel> getSquadPlayers({required int teamId}) async {
    var response = await _apiServices.get(
      endPoint: ApiConst.teamSquadEndPoint(teamId),
    );
    return SquadModel.fromJson(response);
  }

  @override
  Future<MatchesListModel> getTeamMatches({required int teamId}) async {
    var response = await _apiServices.get(
      endPoint: ApiConst.teamMatchesEndPoint(teamId),
    );
    return MatchesListModel.fromJson(response);
  }

  @override
  Future<MatchesListModel> getMoreTeamMatches({required String pageUrl}) async {
    final response = await _apiServices.get(
      endPoint: ApiConst.leagueMoreMatchesEndPoint(pageUrl),
    );
    return MatchesListModel.fromJson(response);
  }

  @override
  Future<TableModel> getTeamStanding({
    required int teamId,
    required int? leagueId,
  }) async {
    var response = await _apiServices.get(
      endPoint: ApiConst.teamStandingEndPoint(teamId, leagueId),
    );
    return TableModel.fromJson(response);
  }

  @override
  Future<NewsModel> getTeamNews({required int teamId}) async {
    var response = await _apiServices.get(
      endPoint: ApiConst.teamNewsEndPoint(teamId),
    );
    return NewsModel.fromJson(response);
  }

  @override
  Future<TeamEntity> getCompetitor({required int teamId}) async {
    final response = await _apiServices.get(
      endPoint: ApiConst.competitorsEndPoint('$teamId'),
    );
    final List competitors = response['competitors'] as List? ?? [];
    if (competitors.isEmpty) {
      throw Exception('Competitor $teamId not found');
    }
    final Map<String, dynamic> competitor = Map<String, dynamic>.from(
      competitors.first as Map,
    );
    final int id = (competitor['id'] as num?)?.toInt() ?? teamId;
    final int countryId = (competitor['countryId'] as num?)?.toInt() ?? 0;
    final int leagueId =
        (competitor['mainCompetitionId'] as num?)?.toInt() ?? 0;
    final int type = (competitor['type'] as num?)?.toInt() ?? 1;
    return TeamEntity(
      teamId: id,
      teamName: competitor['name']?.toString() ?? '',
      teamImage: ApiConst.teamImage(id),
      isNational: type != 1,
      nationalRank: 0,
      countryId: countryId,
      countryName: getCountryName(countryId),
      countryImage: getCountryImage(countryId),
      leagueId: leagueId,
      leagueName: '',
      leagueImage: ApiConst.leagueImage(leagueId),
      squad: competitor['hasSquad'] == true,
      standing: type == 1,
      transfers: competitor['hasTransfers'] == true,
    );
  }
}
