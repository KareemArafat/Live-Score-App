import 'package:live_score_app/shared/entities/match_entity.dart';

class MatchesListEntity {
  String? previousPage;
  String? nextPage;
  List<MatchEntity> gamesList;

  MatchesListEntity({
    required this.previousPage,
    required this.nextPage,
    required this.gamesList,
  });
}
