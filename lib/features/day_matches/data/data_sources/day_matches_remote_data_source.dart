import 'package:dio/dio.dart';
import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/core/api/api_service.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/shared/models/match_model.dart';

abstract class DayMatchesRemoteDataSource {
  Future<List<MatchModel>> getDayMatches({String? day});
}

class DayMatchesRemoteDataSourceImpl extends DayMatchesRemoteDataSource {
  final ApiServices _apiServices;
  CancelToken? _cancelToken;
  final Map _cache = {};
  DayMatchesRemoteDataSourceImpl(this._apiServices);

  @override
  Future<List<MatchModel>> getDayMatches({String? day}) async {
    if (_cache.containsKey(day)) return _cache[day];

    _cancelToken?.cancel();
    _cancelToken = CancelToken();

    var response = await _apiServices.get(
      endPoint: ApiConst.dayMatchesEndPoint(day),
      cancelToken: _cancelToken,
    );

    final List<MatchModel> matches = [];
    final games = response['games'] as List? ?? const [];
    for (var item in games) {
      final match = MatchModel.fromJson(item);
      if (match.homeCompetitor!.name!.contains('(W)')) continue;
      matches.add(match);
    }

    if (day != todayFormat) _cache[day] = matches;
    return matches;
  }
}
