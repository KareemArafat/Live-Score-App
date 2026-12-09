import 'package:dartz/dartz.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/players/domain/entities/player_game_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_profile_entity.dart';

abstract class PlayerRepo {
  Future<Either<Failure, PlayerProfileEntity>> getPlayerProfile({
    required int playerId,
  });

  Future<Either<Failure, List<PlayerGameEntity>>> getPlayerGames({
    required int playerId,
  });
}
