import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/localization/translations.dart';
import 'package:live_score_app/core/widgets/custom_tab_bar_view.dart';
import 'package:live_score_app/features/players/presentation/manager/player_matches_cubit/player_matches_cubit.dart';
import 'package:live_score_app/features/players/presentation/manager/player_profile_cubit/player_profile_cubit.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_career_view.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_matches_view.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_profile_view.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_stats_view.dart';
import 'package:live_score_app/shared/entities/player_entity.dart';

class PlayerTabBar extends StatefulWidget {
  const PlayerTabBar({super.key, required this.player});
  final PlayerEntity player;

  @override
  State<PlayerTabBar> createState() => _PlayerTabBarState();
}

class _PlayerTabBarState extends State<PlayerTabBar> {
  @override
  void initState() {
    super.initState();
    context.read<PlayerProfileCubit>().getPlayerProfile(
      playerId: widget.player.playerId,
    );
    context.read<PlayerMatchesCubit>().getPlayerGames(
      playerId: widget.player.playerId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomTabBarView(
      tabs: [t.profileTab, t.matchesTab, t.statsTab, t.careerTab],
      views: [
        PlayerProfileView(player: widget.player),
        PlayerMatchesView(player: widget.player),
        PlayerStatsView(player: widget.player),
        PlayerCareerView(player: widget.player),
      ],
    );
  }
}
