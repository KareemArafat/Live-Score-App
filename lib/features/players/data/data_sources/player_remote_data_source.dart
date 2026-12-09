import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/core/api/api_service.dart';
import 'package:live_score_app/features/players/data/models/player_games_model.dart';
import 'package:live_score_app/features/players/data/models/player_profile_model.dart';

abstract class PlayerRemoteDataSource {
  Future<PlayerProfileModel> getPlayerProfile({required int playerId});
  Future<PlayerGamesModel> getPlayerGames({required int playerId});
}

class PlayerRemoteDataSourceImpl extends PlayerRemoteDataSource {
  final ApiServices _apiServices;
  PlayerRemoteDataSourceImpl(this._apiServices);

  @override
  Future<PlayerProfileModel> getPlayerProfile({required int playerId}) async {
    final response = await _apiServices.get(
      endPoint: ApiConst.playerProfileEndPoint(playerId),
    );
    return PlayerProfileModel.fromJson(
      response,
      clubNames: await _transferClubNames(response),
    );
  }

  @override
  Future<PlayerGamesModel> getPlayerGames({required int playerId}) async {
    final response = await _apiServices.get(
      endPoint: ApiConst.playerGamesEndPoint(playerId),
    );
    return PlayerGamesModel.fromJson(response);
  }

  Future<Map<int, String>> _transferClubNames(
    Map<String, dynamic> response,
  ) async {
    final Map<int, String> names = <int, String>{};
    final List athletes = response["athletes"] as List? ?? [];
    if (athletes.isEmpty) return names;
    final Map<String, dynamic> athlete = Map<String, dynamic>.from(
      athletes.first as Map,
    );
    final List ids = [];
    for (final item in athlete["transfers"] as List? ?? []) {
      final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
      final int? id = (map["competitorId"] as num?)?.toInt();
      if (id != null && id > 0 && !ids.contains(id)) ids.add(id);
    }
    if (ids.isEmpty) return names;
    try {
      final clubResponse = await _apiServices.get(
        endPoint: ApiConst.competitorsEndPoint(ids.join(',')),
      );
      for (final item in clubResponse["competitors"] as List? ?? []) {
        final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
        final int? id = (map["id"] as num?)?.toInt();
        if (id != null) names[id] = map["name"]?.toString() ?? '';
      }
    } catch (e) {
      return names;
    }
    return names;
  }
}
