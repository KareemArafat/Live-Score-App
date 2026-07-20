import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_error_widget.dart';
import 'package:live_score_app/core/widgets/custom_gradient_widget.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';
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
  var matches = [];

  @override
  void initState() {
    cubit = context.read<TeamMatchesCubit>()
      ..getTeamMatches(teamId: widget.teamId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomGradientWidget(
              child: IconButton(
                onPressed: () => cubit.getPreviousTeamMatches(),
                icon: Icon(
                  Icons.arrow_circle_left_outlined,
                  size: context.rMin(30),
                ),
              ),
            ),
            CustomGradientWidget(
              child: IconButton(
                onPressed: () => cubit.getNextTeamMatches(),
                icon: Icon(
                  Icons.arrow_circle_right_outlined,
                  size: context.rMin(30),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: context.h(6)),
        Expanded(
          child: BlocBuilder<TeamMatchesCubit, TeamMatchesState>(
            builder: (context, state) {
              if (state is MatchesSuccess) {
                return ListView.builder(
                  itemCount: state.leagueMatchesEntity.gamesList.length,
                  itemBuilder: (context, index) => MatchResultRow(
                    matchEntity: state.leagueMatchesEntity.gamesList[index],
                  ),
                );
              } else if (state is MatchesNotAvailable) {
                return Center(
                  child: Text(
                    'No Matches Available',
                    style: AppStyles.body14(context),
                  ),
                );
              } else if (state is MatchesFailure) {
                return CustomErrorWidget(
                  errorMess: state.errorMess,
                  onPressed: () => cubit.getTeamMatches(teamId: widget.teamId),
                );
              } else if (state is PreviousMatchesFailure) {
                return CustomErrorWidget(
                  errorMess: state.errorMess,
                  onPressed: () => cubit.getPreviousTeamMatches(),
                );
              } else if (state is NextMatchesFailure) {
                return CustomErrorWidget(
                  errorMess: state.errorMess,
                  onPressed: () => cubit.getNextTeamMatches(),
                );
              }
              return const CustomLoadingWidget();
            },
          ),
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
