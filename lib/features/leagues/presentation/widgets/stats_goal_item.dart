import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/features/leagues/domain/entities/league_stats_entity/league_player_states_entity.dart';
import 'package:live_score_app/shard/entities/player_entity.dart';
import 'package:live_score_app/shard/widgets/circular_flag.dart';
import 'package:live_score_app/shard/widgets/player_image.dart';
import 'package:live_score_app/shard/widgets/team_identity.dart';

class StatsGoalItem extends StatelessWidget {
  const StatsGoalItem({super.key, required this.player, required this.rank});
  final LeaguePlayersStatsEntity player;
  final int rank;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: player.playerId == 0
          ? null
          : () => GoRouter.of(context).push(
              AppRouters.playerPage,
              extra: PlayerEntity(
                playerId: player.playerId,
                playerName: player.playerName,
                playerImage: player.playerImage,
                teamId: player.teamId,
                teamName: player.teamName,
                teamImage: player.teamLogo,
              ),
            ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.h(12)),
        child: Row(
          children: [
            SizedBox(
              width: context.w(16),
              child: Text(rank.toString(), style: AppStyles.body12(context)),
            ),
            SizedBox(width: context.w(6)),
            PlayerImage(image: player.playerImage, size: context.rMin(40)),
            SizedBox(width: context.w(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    player.playerName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.body14(
                      context,
                    ).copyWith(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: context.h(2)),
                  Row(
                    children: [
                      Flexible(
                        child: TeamIdentity(
                          name: player.teamName,
                          image: player.teamLogo,
                          leading: player.teamIsNational &&
                                  player.teamFlag.isNotEmpty
                              ? CircularFlag(
                                  image: player.teamFlag,
                                  size: context.rMin(5),
                                )
                              : null,
                          markSize: 10,
                          horizontalPadding: 6,
                          verticalPadding: 2,
                          markGap: 4,
                          textStyle: AppStyles.body10(context),
                          onTap: player.teamId == 0
                              ? null
                              : () => GoRouter.of(context).push(
                                  AppRouters.teamPage,
                                  extra: teamEntityOf(
                                    id: player.teamId,
                                    name: player.teamName,
                                    image: player.teamLogo,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: context.w(6)),
            SizedBox(
              width: context.w(50),
              child: Center(
                child: Text(
                  player.goals.toString(),
                  style: AppStyles.body12(context),
                ),
              ),
            ),
            SizedBox(width: context.w(6)),
            SizedBox(
              width: context.w(50),
              child: Center(
                child: Text(
                  player.penalties.toString(),
                  style: AppStyles.body12(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
