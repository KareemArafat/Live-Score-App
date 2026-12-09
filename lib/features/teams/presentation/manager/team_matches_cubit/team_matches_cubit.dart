import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_more_team_matches_use_case.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_matches_use_case.dart';
import 'package:live_score_app/shared/entities/match_entity.dart';
import 'package:live_score_app/shared/entities/matches_list_entity.dart';

part 'team_matches_state.dart';

class TeamMatchesCubit extends Cubit<TeamMatchesState> {
  TeamMatchesCubit(this._getTeamMatchesUseCase, this._getMoreTeamMatchesUseCase)
    : super(MatchesInitial());

  final GetTeamMatchesUseCase _getTeamMatchesUseCase;
  final GetMoreTeamMatchesUseCase _getMoreTeamMatchesUseCase;
  final List<MatchEntity> _matches = [];
  final Set<int> _matchIds = {};
  int? _teamId;
  bool _endPrevious = false;

  static const int _minMatches = 20;

  Future<void> getTeamMatches({required int teamId}) async {
    emit(MatchesLoading());
    _teamId = teamId;
    final result = await _getTeamMatchesUseCase.execute(teamId: teamId);
    if (isClosed) return;
    final page = result.fold<MatchesListEntity?>((l) {
      emit(MatchesFailure(errorMess: l.errorMessage));
      return null;
    }, (r) => r);
    if (page == null) return;
    _matches.clear();
    _matchIds.clear();
    _endPrevious = false;
    _add(page.gamesList);
    if (_matches.isEmpty) {
      emit(MatchesNotAvailable());
      return;
    }
    while (!_endPrevious && (_matches.length < _minMatches || !_hasPlayed)) {
      final added = await _loadOlderMatches();
      if (isClosed) return;
      if (!added) break;
    }
    emit(
      MatchesSuccess(leagueMatchesEntity: _entity(), hasMore: !_endPrevious),
    );
  }

  Future<void> loadMoreMatches() async {
    final current = state;
    if (current is! MatchesSuccess) return;
    if (current.loadingMore || !current.hasMore) return;
    emit(
      MatchesSuccess(
        leagueMatchesEntity: current.leagueMatchesEntity,
        hasMore: true,
        loadingMore: true,
      ),
    );
    await _loadOlderMatches();
    if (isClosed) return;
    emit(
      MatchesSuccess(leagueMatchesEntity: _entity(), hasMore: !_endPrevious),
    );
  }

  Future<bool> _loadOlderMatches() async {
    final teamId = _teamId;
    final afterGame = _oldestId();
    if (teamId == null || afterGame == null) {
      _endPrevious = true;
      return false;
    }
    final result = await _getMoreTeamMatchesUseCase.execute(
      pageUrl: ApiConst.teamMoreMatchesEndPoint(teamId, afterGame),
    );
    if (isClosed) return false;
    final page = result.fold<MatchesListEntity?>((l) => null, (r) => r);
    if (page == null) return false;
    final before = _matches.length;
    _add(page.gamesList);
    if (_matches.length == before) _endPrevious = true;
    return _matches.length > before;
  }

  void _add(List<MatchEntity> games) {
    for (final game in games) {
      if (_matchIds.add(game.matchId)) _matches.add(game);
    }
  }

  int? _oldestId() {
    MatchEntity? oldest;
    for (final match in _matches) {
      final date = _dateOf(match);
      if (date == null) continue;
      if (oldest == null || date.isBefore(_dateOf(oldest)!)) oldest = match;
    }
    return oldest?.matchId;
  }

  bool get _hasPlayed {
    final now = DateTime.now();
    for (final match in _matches) {
      final date = _dateOf(match);
      if (date != null && !date.isAfter(now)) return true;
    }
    return false;
  }

  MatchesListEntity _entity() {
    return MatchesListEntity(
      previousPage: null,
      nextPage: null,
      gamesList: _sorted(),
    );
  }

  List<MatchEntity> _sorted() {
    final dated = <MatchEntity>[];
    final undated = <MatchEntity>[];
    for (final match in _matches) {
      if (_dateOf(match) == null) {
        undated.add(match);
      } else {
        dated.add(match);
      }
    }
    dated.sort((a, b) => _dateOf(a)!.compareTo(_dateOf(b)!));
    return [...dated, ...undated];
  }

  DateTime? _dateOf(MatchEntity match) =>
      DateTime.tryParse(match.date)?.toLocal();
}
