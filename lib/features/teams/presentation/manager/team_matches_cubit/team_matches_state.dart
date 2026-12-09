part of 'team_matches_cubit.dart';

sealed class TeamMatchesState extends Equatable {
  const TeamMatchesState();

  @override
  List<Object> get props => [];
}

final class MatchesInitial extends TeamMatchesState {}

final class MatchesLoading extends TeamMatchesState {}

final class MatchesNotAvailable extends TeamMatchesState {}

final class MatchesFailure extends TeamMatchesState {
  final String errorMess;
  const MatchesFailure({required this.errorMess});

  @override
  List<Object> get props => [errorMess];
}

final class MatchesSuccess extends TeamMatchesState {
  final MatchesListEntity leagueMatchesEntity;
  final bool hasMore;
  final bool loadingMore;
  const MatchesSuccess({
    required this.leagueMatchesEntity,
    this.hasMore = false,
    this.loadingMore = false,
  });

  @override
  List<Object> get props => [leagueMatchesEntity, hasMore, loadingMore];
}
