import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/features/players/presentation/manager/player_profile_cubit/player_profile_cubit.dart';
import 'package:live_score_app/shard/entities/player_entity.dart';
import 'package:live_score_app/shard/widgets/player_image.dart';
import 'package:live_score_app/shard/widgets/team_identity.dart';

class PlayerPageTitle extends StatelessWidget {
  const PlayerPageTitle({super.key, required this.player});
  final PlayerEntity player;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlayerProfileCubit, PlayerProfileState>(
      builder: (context, state) {
        final profile = state is PlayerProfileSuccess ? state.profile : null;
        final String name = profile == null || profile.playerName.isEmpty
            ? player.playerName
            : profile.playerName;
        final String image = profile == null
            ? player.playerImage
            : profile.playerImage;
        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: context.h(24),
            horizontal: context.w(12),
          ),
          child: Row(
            children: [
              PlayerImage(image: image, size: context.rMin(60)),
              SizedBox(width: context.w(12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppStyles.heading18(context)),
                    if (profile != null) ...[
                      SizedBox(height: context.h(8)),
                      Row(
                        children: [
                          Flexible(
                            child: TeamIdentity(
                              name: profile.clubName,
                              image: profile.clubImage,
                              onTap: profile.clubId == 0
                                  ? null
                                  : () => GoRouter.of(context).push(
                                      AppRouters.teamPage,
                                      extra: teamEntityOf(
                                        id: profile.clubId,
                                        name: profile.clubName,
                                        image: profile.clubImage,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
