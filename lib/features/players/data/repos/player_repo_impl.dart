import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/players/data/data_sources/player_remote_data_source.dart';
import 'package:live_score_app/features/players/domain/entities/player_game_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_profile_entity.dart';
import 'package:live_score_app/features/players/domain/repos/player_repo.dart';

class PlayerRepoImpl extends PlayerRepo {
  final PlayerRemoteDataSource _playerRemoteDataSource;
  PlayerRepoImpl(this._playerRemoteDataSource);

  @override
  Future<Either<Failure, PlayerProfileEntity>> getPlayerProfile({
    required int playerId,
  }) async {
    try {
      final profile = await _playerRemoteDataSource.getPlayerProfile(
        playerId: playerId,
      );
      return right(profile.toEntity());
    } catch (e) {
      if (e is DioException) return left(ServerFailure.fromDio(e));

      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PlayerGameEntity>>> getPlayerGames({
    required int playerId,
  }) async {
    try {
      final games = await _playerRemoteDataSource.getPlayerGames(
        playerId: playerId,
      );
      return right(games.toEntityList());
    } catch (e) {
      if (e is DioException) return left(ServerFailure.fromDio(e));

      return left(ServerFailure(e.toString()));
    }
  }
}
