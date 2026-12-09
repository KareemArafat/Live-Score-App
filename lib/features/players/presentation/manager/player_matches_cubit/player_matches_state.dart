part of 'player_matches_cubit.dart';

sealed class PlayerMatchesState extends Equatable {
  const PlayerMatchesState();

  @override
  List<Object> get props => [];
}

final class PlayerMatchesInitial extends PlayerMatchesState {}

final class PlayerMatchesLoading extends PlayerMatchesState {}

final class PlayerMatchesSuccess extends PlayerMatchesState {
  final List<PlayerGameEntity> games;
  const PlayerMatchesSuccess({required this.games});

  @override
  List<Object> get props => [games];
}

final class PlayerMatchesFailure extends PlayerMatchesState {
  final String errorMess;
  const PlayerMatchesFailure({required this.errorMess});

  @override
  List<Object> get props => [errorMess];
}
