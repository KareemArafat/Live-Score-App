import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_entity.dart';
import 'package:live_score_app/shard/entities/player_entity.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/teams/domain/entities/squad_player_entity.dart';
import 'package:live_score_app/shard/widgets/circular_flag.dart';
import 'package:live_score_app/shard/widgets/player_image.dart';
import 'package:live_score_app/shard/widgets/team_identity.dart';

class SquadPlayersItem extends StatelessWidget {
  const SquadPlayersItem({
    super.key,
    required this.player,
    this.isCoach = false,
  });
  final SquadPlayerEntity player;
  final bool isCoach;

  @override
  Widget build(BuildContext context) {
    final int nationalTeamId = player.nationalTeamId ?? 0;
    return ListTile(
      onTap: () => GoRouter.of(context).push(
        isCoach ? AppRouters.coachPage : AppRouters.playerPage,
        extra: isCoach
            ? CoachEntity(
                coachId: player.playerId,
                coachName: player.playerName,
                coachImage: player.playerPhoto,
              )
            : PlayerEntity(
                playerId: player.playerId,
                playerName: player.playerName,
                playerImage: player.playerPhoto,
              ),
      ),
      contentPadding: EdgeInsets.symmetric(
        vertical: context.h(4),
        horizontal: context.w(8),
      ),
      visualDensity: const VisualDensity(vertical: -4),
      dense: true,
      minLeadingWidth: context.rMin(30),
      horizontalTitleGap: context.w(12),
      leading: PlayerImage(image: player.playerPhoto, size: context.rMin(30)),
      title: Text(
        player.playerName,
        style: AppStyles.body12(context).copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: Align(
        alignment: AlignmentDirectional.centerStart,
        child: TeamIdentity(
          name: player.countryName,
          leading: CircularFlag(
            image: player.countryFlag,
            size: context.rMin(5),
          ),
          markSize: 10,
          horizontalPadding: 6,
          verticalPadding: 2,
          markGap: 4,
          textStyle: AppStyles.body10(context),
          onTap: nationalTeamId == 0
              ? null
              : () => GoRouter.of(context).push(
                  AppRouters.teamPage,
                  extra: teamEntityOf(
                    id: nationalTeamId,
                    name: player.countryName,
                    image: player.countryFlag,
                  ),
                ),
        ),
      ),
      trailing: player.playerNumber > 0
          ? Text(
              player.playerNumber.toString(),
              style: AppStyles.body12(context),
            )
          : null,
    );
  }
}
