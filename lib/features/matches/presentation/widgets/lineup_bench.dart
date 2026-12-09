import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/matches/domain/entities/match_details_entity/events_entity.dart';
import 'package:live_score_app/features/matches/domain/entities/match_details_entity/lineup_entity.dart';
import 'package:live_score_app/features/matches/presentation/widgets/lineup_player.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/shard/entities/player_entity.dart';

class LineupBench extends StatelessWidget {
  const LineupBench({super.key, required this.lineup, required this.events});
  final LineupEntity lineup;
  final List<EventEntity> events;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.w(12),
        vertical: context.h(12),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: AppColors.blueGradient,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.substitutions, style: AppStyles.heading16(context)),
          SizedBox(height: context.h(10)),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: (lineup.substitutions ?? [])
                .map(
                  (player) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: player.playerId == 0
                          ? null
                          : () => GoRouter.of(context).push(
                              AppRouters.playerPage,
                              extra: PlayerEntity(
                                playerId: player.playerId,
                                playerName: player.playerName,
                                playerImage: player.playerImage,
                                playerNum: player.playerNum,
                                teamId: player.teamId,
                              ),
                            ),
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: context.h(6),
                            ),
                            child: LineupPlayer(
                              player: player,
                              events: events,
                              photoSize: context.rMin(40),
                            ),
                          ),
                          SizedBox(width: context.w(20)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  player.playerName,
                                  style: AppStyles.body14(
                                    context,
                                  ).copyWith(fontSize: context.sp(16)),
                                ),
                                Text(
                                  player.positionName,
                                  style: AppStyles.body12(
                                    context,
                                  ).copyWith(fontSize: context.sp(14)),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            player.playerNum.toString(),
                            style: AppStyles.body14(
                              context,
                            ).copyWith(fontSize: context.sp(16)),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
