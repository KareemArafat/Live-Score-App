import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_error_widget.dart';
import 'package:live_score_app/features/leagues/presentation/manager/League_players_stats_cubit/league_players_stats_cubit.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/stats_assists_details_bar.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/stats_assists_item.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';

class StatsAssistsView extends StatelessWidget {
  const StatsAssistsView({super.key, required this.leagueId});
  final int leagueId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeaguePlayersStatsCubit, LeaguePlayersStatsState>(
      builder: (context, state) {
        if (state is StatsSuccess) {
          final topAssistsList = state.playersStats.assists;
          if (topAssistsList.isEmpty) {
            return Center(
              child: Text(
                t.noStatsAvailable,
                style: AppStyles.body14(context),
              ),
            );
          }
          return ListView.builder(
            padding: EdgeInsets.only(
              left: context.w(12),
              right: context.w(12),
              top: context.h(12),
            ),
            itemCount: topAssistsList.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) return StatsAssistsDetailsBar();
              return StatsAssistsItem(
                player: topAssistsList[index - 1],
                rank: index,
              );
            },
          );
        } else if (state is StatsFailure) {
          return CustomErrorWidget(
            errorMess: state.errorMess,
            onPressed: () => context
                .read<LeaguePlayersStatsCubit>()
                .getLeaguePlayersStats(leagueId: leagueId),
          );
        } else {
          return CustomLoadingWidget();
        }
      },
    );
  }
}
