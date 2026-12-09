import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_images.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/matches/domain/entities/match_details_entity/events_entity.dart';
import 'package:live_score_app/features/matches/domain/entities/match_details_entity/lineup_member_entity.dart';
import 'package:live_score_app/shard/widgets/player_image.dart';
import 'package:live_score_app/features/matches/presentation/widgets/lineup_player_score.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/shard/entities/player_entity.dart';

class LineupPlayer extends StatelessWidget {
  const LineupPlayer({
    super.key,
    required this.player,
    required this.events,
    this.photoSize,
    this.maxWidth,
  });
  final LineupMemberEntity player;
  final List<EventEntity> events;
  final double? photoSize;
  final double? maxWidth;

  bool isPlayerEvent(EventEntity event) {
    if (event.memberId != 0) return event.memberId == player.lineupPlayerId;
    return player.playerId != 0 && event.playerId == player.playerId;
  }

  int getPlayerGoals() {
    int goals = 0;
    for (var event in events) {
      if (event.eventName == 'Goal' && isPlayerEvent(event)) goals++;
    }
    return goals;
  }

  bool getPlayerStat(String statName) {
    for (var event in events) {
      if (event.eventName == statName &&
          (player.playerId == event.playerId ||
              player.playerId == event.extraPlayerId)) {
        return true;
      }
    }
    return false;
  }

  int getPlayerEventTime(String eventName) {
    for (var event in events) {
      if (event.eventName == eventName &&
          (player.playerId == event.playerId ||
              player.playerId == event.extraPlayerId)) {
        return event.time;
      }
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final size = photoSize ?? context.rMin(40);
    final limit = maxWidth;
    final nameWidth = limit == null || limit > size * 1.8 ? size * 1.8 : limit;
    int goals = 0;
    bool hasYellowCard = false;
    bool hasRedCard = false;
    bool hasSubstitution = false;
    int substitutionTime = 0;
    bool substitutionTimeSet = false;
    for (var event in events) {
      if (event.eventName == 'Goal' && isPlayerEvent(event)) goals++;
      if (player.playerId != event.playerId &&
          player.playerId != event.extraPlayerId) {
        continue;
      }
      if (event.eventName == 'Yellow Card') hasYellowCard = true;
      if (event.eventName == 'Red Card') hasRedCard = true;
      if (event.eventName == 'Substitution') {
        hasSubstitution = true;
        if (!substitutionTimeSet) {
          substitutionTime = event.time;
          substitutionTimeSet = true;
        }
      }
    }
    final assists = player.getStat('Assists');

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
                playerNum: player.playerNum,
                teamId: player.teamId,
              ),
            ),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                width: size,
                height: size,
                child: PlayerImage(image: player.playerImage, size: size),
              ),

              if (hasYellowCard)
                Positioned(
                  left: -size * 0.1,
                  top: size * 0.36,
                  child: Image.asset(AppImages.yellowCard, height: size * 0.23),
                ),

              if (hasRedCard)
                Positioned(
                  left: -size * 0.1,
                  top: size * 0.6,
                  child: Image.asset(AppImages.redCard, height: size * 0.23),
                ),

              if (goals > 0)
                Positioned(
                  left: -size * 0.1,
                  top: size * 0.8,
                  child: LineupPlayerScore(
                    image: AppImages.score,
                    num: goals,
                    isLeft: true,
                    size: size * 0.375,
                  ),
                ),
              if (assists > 0)
                Positioned(
                  right: -size * 0.14,
                  top: size * 0.8,
                  child: LineupPlayerScore(
                    image: AppImages.assist,
                    num: assists,
                    isLeft: false,
                    size: size * 0.375,
                  ),
                ),
              
              if (hasSubstitution)
                Positioned(
                  left: -size * 0.11,
                  top: -size * 0.05,
                  child: Container(
                    width: size * 0.34,
                    height: size * 0.34,
                    padding: EdgeInsets.all(size * 0.05),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      AppImages.substitution,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

              if (hasSubstitution && substitutionTime > 0)
                Positioned(
                  left: -size * 0.15,
                  top: -size * 0.34,
                  child: SizedBox(
                    width: size * 0.42,
                    height: size * 0.24,
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          "$substitutionTime'",
                          style: AppStyles.body8(
                            context,
                          ).copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ),

              if (player.rate > -1)
                Positioned(
                  left: size * 0.76,
                  top: -size * 0.04,
                  child: Container(
                    height: size * 0.33,
                    width: size * 0.6,
                    decoration: BoxDecoration(
                      color: player.hasHighestRanking
                          ? AppColors.baseColor1
                          : player.rate >= 5
                          ? Colors.orangeAccent
                          : Colors.redAccent,
                      gradient: player.rate >= 7 && !player.hasHighestRanking
                          ? AppColors.greenGradient
                          : null,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          player.rate.toString(),
                          style: AppStyles.body8(
                            context,
                          ).copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 10),

          if (!player.isBench)
            SizedBox(
              width: nameWidth,
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    player.playerNum > 0
                        ? '${player.playerNum} ${player.playerShortName}'
                        : player.playerShortName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.blockBody10(
                      context,
                    ).copyWith(color: Colors.white),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
