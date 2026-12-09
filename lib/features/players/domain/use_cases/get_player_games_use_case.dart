import 'package:dartz/dartz.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/players/domain/entities/player_game_entity.dart';
import 'package:live_score_app/features/players/domain/repos/player_repo.dart';

class GetPlayerGamesUseCase {
  final PlayerRepo _playerRepo;

  GetPlayerGamesUseCase(this._playerRepo);

  Future<Either<Failure, List<PlayerGameEntity>>> execute({
    required int playerId,
  }) {
    return _playerRepo.getPlayerGames(playerId: playerId);
  }
}
