import 'package:live_score_app/core/utils/app_const.dart';
import 'package:live_score_app/features/matches/data/models/match_total_stats_model/statistic.dart';
import 'package:live_score_app/features/matches/domain/entities/match_total_stats_entity/match_stat_entity.dart';
import 'package:live_score_app/features/matches/domain/entities/match_total_stats_entity/match_total_stats_entity.dart';
import 'package:live_score_app/shared/models/team_model.dart';

class MatchTotalStatsModel {
  MatchTotalStatsModel({required this.statistics, required this.competitors});

  final List<Statistic> statistics;
  final List<TeamModel> competitors;

  factory MatchTotalStatsModel.fromJson(Map<String, dynamic> json) {
    return MatchTotalStatsModel(
      statistics: json["statistics"] == null
          ? []
          : List<Statistic>.from(
              json["statistics"]!.map((x) => Statistic.fromJson(x)),
            ),

      competitors: json["competitors"] == null
          ? []
          : List<TeamModel>.from(
              json["competitors"]!.map((x) => TeamModel.fromJson(x)),
            ),
    );
  }

  MatchTotalStatsEntity toEntity() {
    final List<MatchStatEntity> homeStats = [];
    final List<MatchStatEntity> awayStats = [];
    if (competitors.length < 2) {
      return MatchTotalStatsEntity(homeStats: homeStats, awayStats: awayStats);
    }
    final homeId = competitors[0].id;
    final awayId = competitors[1].id;
    for (var item in statistics) {
      if (!AppConst.matchStatsIdsList.contains(item.id)) {
        continue;
      }
      if (item.competitorId == homeId) {
        homeStats.add(item);
      } else if (item.competitorId == awayId) {
        awayStats.add(item);
      }
    }
    return MatchTotalStatsEntity(homeStats: homeStats, awayStats: awayStats);
  }
}
