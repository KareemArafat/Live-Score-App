import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/fav_teams/presentation/widgets/fav_icon.dart';
import 'package:live_score_app/shard/entities/team_entity.dart';
import 'package:live_score_app/core/widgets/custom_network_image.dart';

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
          CustomNetworkImage(imageUrl: team.teamImage, size: context.rMin(60)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(team.teamName, style: AppStyles.heading18(context)),
              Text(
                team.isNational
                    ? 'Rank ${team.nationalRank}'
                    : team.countryName,
                style: AppStyles.grayBody12(context),
              ),
            ],
          ),
          Spacer(),
          FavIcon(team: team),
        ],
      ),
    );
  }
}
