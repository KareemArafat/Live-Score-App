import 'package:flutter/material.dart';
import 'package:live_score_app/core/localization/translations.dart';
import 'package:live_score_app/core/widgets/custom_tab_bar_view.dart';
import 'package:live_score_app/features/leagues/presentation/views/league_details_page.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/league_matches_view.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/league_news_view.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/league_stats_view.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/league_table_view.dart';
import 'package:provider/provider.dart';

class LeagueTapBar extends StatelessWidget {
  const LeagueTapBar({super.key});

  @override
  Widget build(BuildContext context) {
    final leagueEntity = context.read<LeagueEntityProvider>().leagueEntity;
    return CustomTabBarView(
      tabs: [
        if (leagueEntity.standings) t.tableTab,
        t.matchesTab,
        if (leagueEntity.stats) t.statsTab,
        t.newsTab,
      ],
      views: [
        if (leagueEntity.standings) const LeagueTableView(),
        const LeagueMatchesView(),
        if (leagueEntity.stats) const LeagueStatsView(),
        const LeagueNewsView(),
      ],
    );
  }
}
