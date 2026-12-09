import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/features/players/domain/entities/player_game_entity.dart';
import 'package:live_score_app/features/players/domain/use_cases/get_player_games_use_case.dart';
part 'player_matches_state.dart';

class PlayerMatchesCubit extends Cubit<PlayerMatchesState> {
  PlayerMatchesCubit(this.getPlayerGamesUseCase)
    : super(PlayerMatchesInitial());

  final GetPlayerGamesUseCase getPlayerGamesUseCase;

  void getPlayerGames({required int playerId}) async {
    emit(PlayerMatchesLoading());
    var result = await getPlayerGamesUseCase.execute(playerId: playerId);
    if (isClosed) return;

    result.fold(
      (l) => emit(PlayerMatchesFailure(errorMess: l.errorMessage)),
      (r) => emit(PlayerMatchesSuccess(games: r)),
    );
  }
}
