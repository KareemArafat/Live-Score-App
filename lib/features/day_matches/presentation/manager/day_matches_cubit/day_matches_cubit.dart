import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/features/day_matches/domain/use_cases/get_all_matches_use_case.dart';
import 'package:live_score_app/features/day_matches/domain/use_cases/get_fav_matches_use_case.dart';
import 'package:live_score_app/shared/entities/match_entity.dart';
part 'day_matches_state.dart';

class DayMatchesCubit extends Cubit<DayMatchesState> {
  DayMatchesCubit(this._getDayMatchesUseCase, this._getFavMatchesUseCase)
    : super(DayMatchesInitial());

  final GetAllMatchesUseCase _getDayMatchesUseCase;
  final GetFavMatchesUseCase _getFavMatchesUseCase;
  String day = todayFormat;
  getDayMatches({bool isRefresh = false}) async {
    final requestedDay = day;
    isRefresh ? emit(RefreshLoading()) : emit(DayMatchesLoading());

    final result = await _getDayMatchesUseCase.execute(day: requestedDay);
    if (requestedDay != day) return;
    result.fold(
      (l) {
        if (l.errorMessage == 'cancelled') return;
        emit(DayMatchesFailure(errMess: l.errorMessage));
      },
      (r) {
        final favMatches = _getFavMatchesUseCase.execute(allMatches: r);
        emit(DayMatchesSuccess(allMatches: r, favMatches: favMatches));
      },
    );
  }
}
