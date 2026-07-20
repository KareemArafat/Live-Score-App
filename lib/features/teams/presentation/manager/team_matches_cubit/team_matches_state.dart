part of 'team_matches_cubit.dart';

sealed class TeamMatchesState extends Equatable {
  const TeamMatchesState();

  @override
  List<Object> get props => [];
}

final class MatchesInitial extends TeamMatchesState {}

final class MatchesLoading extends TeamMatchesState {}

final class PreviousMatchesLoading extends TeamMatchesState {}

final class NextMatchesLoading extends TeamMatchesState {}

final class MatchesNotAvailable extends TeamMatchesState {}

final class MatchesFailure extends TeamMatchesState {
  final String errorMess;
  const MatchesFailure({required this.errorMess});
}

final class PreviousMatchesFailure extends TeamMatchesState {
  final String errorMess;
  const PreviousMatchesFailure({required this.errorMess});
}

final class NextMatchesFailure extends TeamMatchesState {
  final String errorMess;
  const NextMatchesFailure({required this.errorMess});
}

final class MatchesSuccess extends TeamMatchesState {
  final MatchesListEntity leagueMatchesEntity;
  const MatchesSuccess({required this.leagueMatchesEntity});
}
