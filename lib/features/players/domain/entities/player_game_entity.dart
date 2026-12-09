import 'package:equatable/equatable.dart';

class PlayerGameEntity extends Equatable {
  const PlayerGameEntity({
    required this.gameId,
    required this.startTime,
    required this.competitionId,
    required this.competitionName,
    required this.homeTeamId,
    required this.homeTeamName,
    required this.homeTeamImage,
    required this.homeScore,
    required this.awayTeamId,
    required this.awayTeamName,
    required this.awayTeamImage,
    required this.awayScore,
    required this.teamId,
    required this.played,
    required this.minutes,
    required this.rating,
    required this.ratingColor,
  });

  final int gameId;
  final DateTime? startTime;
  final int competitionId;
  final String competitionName;
  final int homeTeamId;
  final String homeTeamName;
  final String homeTeamImage;
  final int homeScore;
  final int awayTeamId;
  final String awayTeamName;
  final String awayTeamImage;
  final int awayScore;
  final int teamId;
  final bool played;
  final String minutes;
  final double? rating;
  final String ratingColor;

  @override
  List<Object?> get props => [
    gameId,
    startTime,
    competitionId,
    competitionName,
    homeTeamId,
    homeTeamName,
    homeTeamImage,
    homeScore,
    awayTeamId,
    awayTeamName,
    awayTeamImage,
    awayScore,
    teamId,
    played,
    minutes,
    rating,
    ratingColor,
  ];
}
