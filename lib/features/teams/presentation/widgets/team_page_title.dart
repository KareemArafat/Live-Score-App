import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/fav_teams/presentation/manager/manage_fav_teams_cubit/manage_fav_teams_cubit.dart';
import 'package:live_score_app/features/fav_teams/presentation/manager/manage_fav_teams_cubit/manage_fav_teams_state.dart';
import 'package:live_score_app/features/fav_teams/presentation/widgets/fav_icon.dart';
import 'package:live_score_app/shard/entities/team_entity.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

class TeamPageTitle extends StatelessWidget {
  const TeamPageTitle({super.key, required this.team});
  final TeamEntity team;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: context.h(24),
        horizontal: context.w(12),
      ),
      child: Row(
        children: [
          TeamImage(image: team.teamImage, size: context.rMin(60)),
          SizedBox(width: context.w(12)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(team.teamName, style: AppStyles.heading18(context)),
              if (!team.isNational || team.nationalRank > 0)
                Text(
                  team.isNational
                      ? 'Rank ${team.nationalRank}'
                      : team.countryName,
                  style: AppStyles.grayBody12(context),
                ),
            ],
          ),
          Spacer(),
          BlocBuilder<ManageFavTeamsCubit, ManageFavTeamsState>(
            builder: (context, state) {
              final isFav =
                  state is GetFavTeamsSuccess &&
                  state.teams.any((item) => item.teamId == team.teamId);
              return FavIcon(
                key: ValueKey(team.teamId),
                team: team,
                isFav: isFav,
              );
            },
          ),
        ],
      ),
    );
  }
}
