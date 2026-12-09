import 'package:live_score_app/shared/entities/matches_list_entity.dart';
import 'package:live_score_app/shared/models/match_model.dart';
import 'package:live_score_app/shared/models/matches_list_model/paging.dart';

class MatchesListModel extends MatchesListEntity {
  final Paging? paging;
  final List<MatchModel>? games;

  MatchesListModel({this.paging, this.games})
    : super(
        previousPage: paging?.previousPage,
        nextPage: paging?.nextPage,
        gamesList: games ?? [],
      );

  factory MatchesListModel.fromJson(Map<String, dynamic> json) {
    return MatchesListModel(
      paging: json['paging'] != null ? Paging.fromJson(json['paging']) : null,
      games: (json['games'] as List<dynamic>?)
          ?.map((e) => MatchModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
