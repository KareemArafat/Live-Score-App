import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/shard/entities/table_entity.dart';
import 'package:live_score_app/features/leagues/domain/use_cases/get_league_table_use_case.dart';

part 'league_table_state.dart';

class LeagueTableCubit extends Cubit<LeagueTableState> {
  LeagueTableCubit(this.getLeagueTableUseCase) : super(TableInitial());

  final GetLeagueTableUseCase getLeagueTableUseCase;
  int? season;

  void getLeagueTable({required int leagueId, required int? season}) async {
    this.season = season;
    emit(TableLoading());

    var result = await getLeagueTableUseCase.execute(
      leagueId: leagueId,
      season: season,
    );

    if (isClosed) return;

    result.fold(
      (l) => emit(TableFailure(errorMess: l.errorMessage)),
      (r) {
        this.season = r.currentSeason;
        emit(TableSuccess(table: r));
      },
    );
  }
}
