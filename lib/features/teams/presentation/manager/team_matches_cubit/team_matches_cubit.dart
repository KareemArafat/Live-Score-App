import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_more_team_matches_use_case.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_matches_use_case.dart';
import 'package:live_score_app/shard/entities/matches_list_entity.dart';

part 'team_matches_state.dart';

class TeamMatchesCubit extends Cubit<TeamMatchesState> {
  TeamMatchesCubit(this._getTeamMatchesUseCase, this._getMoreTeamMatchesUseCase)
    : super(MatchesInitial());

  final GetTeamMatchesUseCase _getTeamMatchesUseCase;
  final GetMoreTeamMatchesUseCase _getMoreTeamMatchesUseCase;
  final List<MatchesListEntity> pages = [];
  int index = 0;
  bool endNext = false;
  bool endPrevious = false;

  Future<void> getTeamMatches({required int teamId}) async {
    emit(MatchesLoading());
    final result = await _getTeamMatchesUseCase.execute(teamId: teamId);
    result.fold((l) => emit(MatchesFailure(errorMess: l.errorMessage)), (r) {
      pages.clear();
      endNext = endPrevious = false;
      index = 0;
      pages.add(r);
      if (r.gamesList.isEmpty) return emit(MatchesNotAvailable());
      emit(MatchesSuccess(leagueMatchesEntity: r));
    });
  }

  Future<void> getPreviousTeamMatches() async {
    endNext = false;
    if (state is NextMatchesFailure || state is NextMatchesLoading) {
      return emit(MatchesSuccess(leagueMatchesEntity: pages[index]));
    }
    if (pages.isEmpty ||
        pages[index].gamesList.isEmpty ||
        endPrevious ||
        state is PreviousMatchesLoading ||
        state is PreviousMatchesFailure) {
      return;
    }
    emit(PreviousMatchesLoading());
    if (index > 0) {
      return emit(MatchesSuccess(leagueMatchesEntity: pages[--index]));
    }
    final result = await _getMoreTeamMatchesUseCase.execute(
      pageUrl: pages[index].previousPage!,
    );
    result.fold(
      (l) => emit(PreviousMatchesFailure(errorMess: l.errorMessage)),
      (r) {
        if (r.previousPage == null) {
          endPrevious = true;
          return emit(MatchesSuccess(leagueMatchesEntity: pages[index]));
        }
        pages.insert(0, r);
        index = 0;
        emit(MatchesSuccess(leagueMatchesEntity: r));
      },
    );
  }

  Future<void> getNextTeamMatches() async {
    endPrevious = false;
    if (state is PreviousMatchesFailure || state is PreviousMatchesLoading) {
      return emit(MatchesSuccess(leagueMatchesEntity: pages[index]));
    }
    if (pages.isEmpty ||
        pages[index].gamesList.isEmpty ||
        endNext ||
        state is NextMatchesLoading ||
        state is NextMatchesFailure) {
      return;
    }
    emit(NextMatchesLoading());
    if (index + 1 < pages.length) {
      return emit(MatchesSuccess(leagueMatchesEntity: pages[++index]));
    }
    final result = await _getMoreTeamMatchesUseCase.execute(
      pageUrl: pages[index].nextPage!,
    );
    result.fold((l) => emit(NextMatchesFailure(errorMess: l.errorMessage)), (
      r,
    ) {
      if (r.nextPage == null) {
        endNext = true;
        return emit(MatchesSuccess(leagueMatchesEntity: pages[index]));
      }
      pages.add(r);
      index++;
      emit(MatchesSuccess(leagueMatchesEntity: r));
    });
  }
}
