import 'package:dartz/dartz.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/players/domain/entities/player_profile_entity.dart';
import 'package:live_score_app/features/players/domain/repos/player_repo.dart';

class GetPlayerProfileUseCase {
  final PlayerRepo _playerRepo;

  GetPlayerProfileUseCase(this._playerRepo);

  Future<Either<Failure, PlayerProfileEntity>> execute({
    required int playerId,
  }) {
    return _playerRepo.getPlayerProfile(playerId: playerId);
  }
}
