import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/leagues/presentation/views/league_details_page.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/league_matches_view.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/league_news_view.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/league_stats_view.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/league_table_view.dart';
import 'package:live_score_app/shard/entities/league_entity.dart';
import 'package:provider/provider.dart';

class LeagueTapBar extends StatefulWidget {
  const LeagueTapBar({super.key});

  @override
  State<LeagueTapBar> createState() => _LeagueTapBarState();
}

class _LeagueTapBarState extends State<LeagueTapBar>
    with SingleTickerProviderStateMixin {
  late LeagueEntity leagueEntity;
  late TabController tabController;

  int getTabsNum() {
    final count = [
      leagueEntity.standings,
      leagueEntity.stats,
    ].where((e) => e).length;
    return count + 2;
  }

  @override
  void initState() {
    leagueEntity = context.read<LeagueEntityProvider>().leagueEntity;
    tabController = TabController(length: getTabsNum(), vsync: this);
    super.initState();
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
          indicator: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.white),
          ),
          tabs: [
            if (leagueEntity.standings)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Text(t.tableTab),
              ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(t.matches),
            ),
            if (leagueEntity.stats)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Text(t.statsTab),
              ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(t.newsTab),
            ),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: [
              if (leagueEntity.standings) LeagueTableView(),
              LeagueMatchesView(),
              if (leagueEntity.stats) LeagueStatsView(),
              LeagueNewsView(),
            ],
          ),
        ),
      ],
    );
  }
}
