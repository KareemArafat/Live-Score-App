import 'package:equatable/equatable.dart';

class PlayerTrophyEntity extends Equatable {
  const PlayerTrophyEntity({
    required this.competitionId,
    required this.name,
    required this.count,
  });

  final int competitionId;
  final String name;
  final int count;

  @override
  List<Object?> get props => [competitionId, name, count];
}
