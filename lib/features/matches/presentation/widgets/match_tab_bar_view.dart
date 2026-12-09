import 'package:flutter/material.dart';
import 'package:live_score_app/features/matches/presentation/widgets/events_view.dart';
import 'package:live_score_app/features/matches/presentation/widgets/lineup_tab_bar.dart';
import 'package:live_score_app/features/matches/presentation/widgets/match_stats_view.dart';

class MatchTabBarView extends StatelessWidget {
  const MatchTabBarView({
    super.key,
    required this.tabController,
    required this.showLineup,
    required this.showStats,
  });
  final TabController tabController;
  final bool showLineup;
  final bool showStats;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.white.withAlpha(15),
        child: TabBarView(
          controller: tabController,
          children: [
            EventsView(),
            if (showLineup) MatchLineupTabBar(),
            if (showStats) MatchStatsView(),
          ],
        ),
      ),
    );
  }
}
