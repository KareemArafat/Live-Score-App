import 'package:equatable/equatable.dart';

class LeaguePlayersStatsEntity extends Equatable {
  final int playerId;
  final String playerName;
  final String playerImage;
  final int teamId;
  final String teamName;
  final String teamLogo;
  final String teamFlag;
  final bool teamIsNational;
  final String? goals;
  final String? assists;
  final String? penalties;

  const LeaguePlayersStatsEntity({
    required this.playerId,
    required this.playerName,
    required this.playerImage,
    required this.teamId,
    required this.teamName,
    required this.teamLogo,
    this.teamFlag = '',
    this.teamIsNational = false,
    this.goals,
    this.assists,
    this.penalties,
  });

  @override
  List<Object?> get props => [
    playerId,
    playerName,
    playerImage,
    teamId,
    teamName,
    teamLogo,
    teamFlag,
    teamIsNational,
    goals,
    assists,
    penalties,
  ];
}
