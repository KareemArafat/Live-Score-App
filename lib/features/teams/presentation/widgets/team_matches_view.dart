import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_error_widget.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';
import 'package:live_score_app/features/day_matches/presentation/widgets/day_matches_loading_indicator.dart';
import 'package:live_score_app/features/teams/presentation/manager/team_matches_cubit/team_matches_cubit.dart';
import 'package:live_score_app/shard/widgets/match_result_row.dart';

class TeamMatchesView extends StatefulWidget {
  const TeamMatchesView({super.key, required this.teamId});
  final int teamId;

  @override
  State<TeamMatchesView> createState() => _TeamMatchesViewState();
}

class _TeamMatchesViewState extends State<TeamMatchesView>
    with AutomaticKeepAliveClientMixin {
  late TeamMatchesCubit cubit;

  @override
  void initState() {
    cubit = context.read<TeamMatchesCubit>()
      ..getTeamMatches(teamId: widget.teamId);
    super.initState();
  }

  Future<void> _loadMore() async {
    final state = cubit.state;
    if (state is! MatchesSuccess) return;
    if (!state.hasMore || state.loadingMore) return;
    await cubit.loadMoreMatches();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocBuilder<TeamMatchesCubit, TeamMatchesState>(
      builder: (context, state) {
        if (state is MatchesSuccess) {
          return Stack(
            children: [
              _matchesList(state),
              if (state.loadingMore)
                const DayMatchesLoadingIndicator(),
            ],
          );
        } else if (state is MatchesNotAvailable) {
          return Center(
            child: Text(
              t.noMatchesAvailable,
              style: context.regular14White,
            ),
          );
        } else if (state is MatchesFailure) {
          return CustomErrorWidget(
            errorMess: state.errorMess,
            onPressed: () => cubit.getTeamMatches(teamId: widget.teamId),
          );
        }
        return const CustomLoadingWidget();
      },
    );
  }

  Widget _matchesList(MatchesSuccess state) {
    final matches = state.leagueMatchesEntity.gamesList;
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.depth != 0) return false;
        if (notification.metrics.extentBefore > 50) return false;
        _loadMore();
        return false;
      },
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 25),
        child: Column(
          children: [
            for (final match in matches) MatchResultRow(matchEntity: match),
          ],
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
