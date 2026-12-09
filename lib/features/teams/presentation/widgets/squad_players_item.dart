import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/teams/domain/entities/squad_player_entity.dart';
import 'package:live_score_app/shard/widgets/circular_flag.dart';
import 'package:live_score_app/shard/widgets/player_image.dart';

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
    return ListTile(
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
      subtitle: Row(
        children: [
          CircularFlag(image: player.countryFlag, size: context.rMin(6)),
          SizedBox(width: context.w(6)),
          Text(player.countryName, style: AppStyles.grayBody10(context)),
        ],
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
