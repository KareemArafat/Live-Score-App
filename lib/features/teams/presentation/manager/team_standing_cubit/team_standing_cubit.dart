import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_standing_use_case.dart';
import 'package:live_score_app/shared/entities/table_entity.dart';

part 'team_standing_state.dart';

class TeamStandingCubit extends Cubit<TeamStandingState> {
  TeamStandingCubit(this.getTeamStandingUseCase)
    : super(TeamTableRankInitial());

  final GetTeamStandingUseCase getTeamStandingUseCase;

  void getTeamStanding({required int teamId, int? leagueId}) async {
    emit(TeamTableRankLoading());
    final result = await getTeamStandingUseCase.execute(
      teamId: teamId,
      leagueId: leagueId,
    );
    if (isClosed) return;
    result.fold(
      (l) => emit(TeamTableRankFailure(errorMess: l.errorMessage)),
      (r) => emit(TeamTableRankSuccess(table: r)),
    );
  }
}
