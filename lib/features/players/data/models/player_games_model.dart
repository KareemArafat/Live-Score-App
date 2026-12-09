import 'package:live_score_app/features/players/data/models/player_game_model.dart';
import 'package:live_score_app/features/players/domain/entities/player_game_entity.dart';

class PlayerGamesModel {
  PlayerGamesModel({required this.games});

  final List<PlayerGameModel> games;

  factory PlayerGamesModel.fromJson(Map<String, dynamic> json) {
    final List list = json["games"] as List? ?? [];
    return PlayerGamesModel(
      games: List<PlayerGameModel>.from(
        list.map(
          (x) => PlayerGameModel.fromJson(Map<String, dynamic>.from(x as Map)),
        ),
      ),
    );
  }

  List<PlayerGameEntity> toEntityList() {
    return List<PlayerGameEntity>.from(games.map((x) => x.toEntity()));
  }
}
