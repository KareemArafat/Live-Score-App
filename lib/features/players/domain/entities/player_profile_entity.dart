import 'package:equatable/equatable.dart';
import 'package:live_score_app/features/players/domain/entities/player_competition_stats_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_season_competition_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_transfer_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_trophy_entity.dart';

class PlayerProfileEntity extends Equatable {
  const PlayerProfileEntity({
    required this.playerId,
    required this.playerName,
    required this.playerImage,
    required this.nationalPlayerImage,
    required this.age,
    required this.height,
    required this.preferredFoot,
    required this.birthdate,
    required this.jerseyNum,
    required this.contractUntil,
    required this.bio,
    required this.nationalTeamText,
    required this.positionName,
    this.formationPositionName = '',
    required this.nationalityName,
    required this.countryCode,
    this.countryId = 0,
    required this.clubId,
    required this.clubName,
    required this.clubImage,
    required this.nationalTeamId,
    required this.nationalTeamName,
    required this.mainLeagueId,
    required this.competitionStats,
    required this.trophies,
    required this.transfers,
    required this.seasonCompetitions,
  });

  final int playerId;
  final String playerName;
  final String playerImage;
  final String nationalPlayerImage;
  final int? age;
  final String height;
  final String preferredFoot;
  final String birthdate;
  final int? jerseyNum;
  final String contractUntil;
  final String bio;
  final String nationalTeamText;
  final String positionName;
  final String formationPositionName;
  final String nationalityName;
  final String countryCode;
  final int countryId;
  final int clubId;
  final String clubName;
  final String clubImage;
  final int nationalTeamId;
  final String nationalTeamName;
  final int mainLeagueId;
  final List<PlayerCompetitionStatsEntity> competitionStats;
  final List<PlayerTrophyEntity> trophies;
  final List<PlayerTransferEntity> transfers;
  final List<PlayerSeasonCompetitionEntity> seasonCompetitions;

  @override
  List<Object?> get props => [
    playerId,
    playerName,
    playerImage,
    nationalPlayerImage,
    age,
    height,
    preferredFoot,
    birthdate,
    jerseyNum,
    contractUntil,
    bio,
    nationalTeamText,
    positionName,
    formationPositionName,
    nationalityName,
    countryCode,
    countryId,
    clubId,
    clubName,
    clubImage,
    nationalTeamId,
    nationalTeamName,
    mainLeagueId,
    competitionStats,
    trophies,
    transfers,
    seasonCompetitions,
  ];
}
