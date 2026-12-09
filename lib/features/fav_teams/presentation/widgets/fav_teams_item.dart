import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/features/fav_teams/presentation/widgets/fav_icon.dart';
import 'package:live_score_app/shard/entities/team_entity.dart';
import 'package:live_score_app/core/widgets/custom_gradient_border.dart';
import 'package:live_score_app/shard/widgets/circular_flag.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

class FavTeamsItem extends StatelessWidget {
  const FavTeamsItem({super.key, required this.teamEntity});
  final TeamEntity teamEntity;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          GoRouter.of(context).push(AppRouters.teamPage, extra: teamEntity),
      child: CustomGradientBorder(
        linearGradient: AppColors.blueGradient,
        border: 12,
        child: SizedBox(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.w(10),
              vertical: context.h(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    TeamImage(
                      image: teamEntity.teamImage,
                      size: context.rMin(50),
                    ),
                    const Spacer(),
                    FavIcon(
                      key: ValueKey(teamEntity.teamId),
                      team: teamEntity,
                      isFav: true,
                    ),
                  ],
                ),
                const Spacer(),
                Text(teamEntity.teamName, style: context.medium16White),
                SizedBox(height: context.h(6)),
                Row(
                  children: [
                    CircularFlag(
                      image: teamEntity.countryImage,
                      size: context.rMin(6),
                    ),
                    SizedBox(width: context.w(6)),
                    Text(
                      teamEntity.countryName,
                      style: context.regular12White,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
