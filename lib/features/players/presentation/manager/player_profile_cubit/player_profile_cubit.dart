import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/features/players/domain/entities/player_profile_entity.dart';
import 'package:live_score_app/features/players/domain/use_cases/get_player_profile_use_case.dart';
part 'player_profile_state.dart';

class PlayerProfileCubit extends Cubit<PlayerProfileState> {
  PlayerProfileCubit(this.getPlayerProfileUseCase)
    : super(PlayerProfileInitial());

  final GetPlayerProfileUseCase getPlayerProfileUseCase;

  void getPlayerProfile({required int playerId}) async {
    emit(PlayerProfileLoading());
    var result = await getPlayerProfileUseCase.execute(playerId: playerId);
    if (isClosed) return;

    result.fold(
      (l) => emit(PlayerProfileFailure(errorMess: l.errorMessage)),
      (r) => emit(PlayerProfileSuccess(profile: r)),
    );
  }
}
