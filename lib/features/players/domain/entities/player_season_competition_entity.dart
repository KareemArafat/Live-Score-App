import 'package:equatable/equatable.dart';

class PlayerSeasonCompetitionEntity extends Equatable {
  const PlayerSeasonCompetitionEntity({
    required this.categoryName,
    required this.competitionId,
    required this.competitionName,
  });

  final String categoryName;
  final int competitionId;
  final String competitionName;

  @override
  List<Object?> get props => [categoryName, competitionId, competitionName];
}
