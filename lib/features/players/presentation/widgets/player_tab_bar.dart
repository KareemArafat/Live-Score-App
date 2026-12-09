import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/players/presentation/manager/player_matches_cubit/player_matches_cubit.dart';
import 'package:live_score_app/features/players/presentation/manager/player_profile_cubit/player_profile_cubit.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_career_view.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_matches_view.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_profile_view.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_stats_view.dart';
import 'package:live_score_app/shard/entities/player_entity.dart';

class PlayerTabBar extends StatefulWidget {
  const PlayerTabBar({super.key, required this.player});
  final PlayerEntity player;

  @override
  State<PlayerTabBar> createState() => _PlayerTabBarState();
}

class _PlayerTabBarState extends State<PlayerTabBar>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
    context.read<PlayerProfileCubit>().getPlayerProfile(
      playerId: widget.player.playerId,
    );
    context.read<PlayerMatchesCubit>().getPlayerGames(
      playerId: widget.player.playerId,
    );
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          dividerColor: Colors.transparent,
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          unselectedLabelStyle: AppStyles.body14(context),
          labelStyle: AppStyles.body14(context),
          tabAlignment: TabAlignment.center,
          padding: EdgeInsets.symmetric(vertical: context.h(12)),
          isScrollable: true,
          controller: tabController,
          tabs: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(t.profileTab),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(t.matches),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(t.statsTab),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(t.careerTab),
            ),
          ],
          indicator: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.white),
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: [
              PlayerProfileView(player: widget.player),
              PlayerMatchesView(player: widget.player),
              PlayerStatsView(player: widget.player),
              PlayerCareerView(player: widget.player),
            ],
          ),
        ),
      ],
    );
  }
}
