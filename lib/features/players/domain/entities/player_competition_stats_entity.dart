import 'package:equatable/equatable.dart';
import 'package:live_score_app/features/players/domain/entities/player_stat_row_entity.dart';

class PlayerCompetitionStatsEntity extends Equatable {
  const PlayerCompetitionStatsEntity({
    required this.competitionId,
    required this.competitionName,
    required this.stats,
  });

  final int competitionId;
  final String competitionName;
  final List<PlayerStatRowEntity> stats;

  @override
  List<Object?> get props => [competitionId, competitionName, stats];
}
