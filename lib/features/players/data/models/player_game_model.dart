import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/features/players/domain/entities/player_game_entity.dart';

class PlayerGameModel {
  PlayerGameModel({
    required this.gameId,
    required this.startTime,
    required this.competitionId,
    required this.competitionName,
    required this.homeTeamId,
    required this.homeTeamName,
    required this.homeScore,
    required this.awayTeamId,
    required this.awayTeamName,
    required this.awayScore,
    required this.teamId,
    required this.played,
    required this.minutes,
    required this.rating,
    required this.ratingColor,
  });

  final int? gameId;
  final DateTime? startTime;
  final int? competitionId;
  final String? competitionName;
  final int? homeTeamId;
  final String? homeTeamName;
  final int? homeScore;
  final int? awayTeamId;
  final String? awayTeamName;
  final int? awayScore;
  final int? teamId;
  final bool? played;
  final String? minutes;
  final double? rating;
  final String? ratingColor;

  factory PlayerGameModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> game = json["game"] == null
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(json["game"] as Map);
    final Map<String, dynamic> home = game["homeCompetitor"] == null
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(game["homeCompetitor"] as Map);
    final Map<String, dynamic> away = game["awayCompetitor"] == null
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(game["awayCompetitor"] as Map);

    String? minutes;
    double? rating;
    String? ratingColor;
    final List stats = json["athleteStats"] as List? ?? [];
    for (final item in stats) {
      if (item is! Map) continue;
      final int? type = item["type"] as int?;
      final String value = item["value"]?.toString() ?? '';
      if (type == 229) minutes = value;
      if (type == 0) {
        rating = double.tryParse(value);
        ratingColor = item["bgColor"]?.toString();
      }
    }

    return PlayerGameModel(
      gameId: game["id"] as int?,
      startTime: DateTime.tryParse(game["startTime"]?.toString() ?? ''),
      competitionId: game["competitionId"] as int?,
      competitionName: game["competitionDisplayName"] as String?,
      homeTeamId: home["id"] as int?,
      homeTeamName: home["name"] as String?,
      homeScore: (home["score"] as num?)?.toInt(),
      awayTeamId: away["id"] as int?,
      awayTeamName: away["name"] as String?,
      awayScore: (away["score"] as num?)?.toInt(),
      teamId: json["relatedCompetitor"] as int?,
      played: json["played"] as bool?,
      minutes: minutes,
      rating: rating,
      ratingColor: ratingColor,
    );
  }

  PlayerGameEntity toEntity() {
    final int home = homeTeamId ?? 0;
    final int away = awayTeamId ?? 0;
    return PlayerGameEntity(
      gameId: gameId ?? 0,
      startTime: startTime,
      competitionId: competitionId ?? 0,
      competitionName: competitionName ?? '',
      homeTeamId: home,
      homeTeamName: homeTeamName ?? '',
      homeTeamImage: ApiConst.teamImage(home),
      homeScore: homeScore ?? -1,
      awayTeamId: away,
      awayTeamName: awayTeamName ?? '',
      awayTeamImage: ApiConst.teamImage(away),
      awayScore: awayScore ?? -1,
      teamId: teamId ?? 0,
      played: played ?? false,
      minutes: minutes ?? '',
      rating: rating,
      ratingColor: ratingColor ?? '',
    );
  }
}
