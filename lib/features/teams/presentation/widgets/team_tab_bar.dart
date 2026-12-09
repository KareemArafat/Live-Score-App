import 'package:live_score_app/core/theme/app_padding.dart';
import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_news_view.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_standing_view.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_matches_view.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_squad_view.dart';
import 'package:live_score_app/shard/entities/team_entity.dart';

class TeamTabBar extends StatefulWidget {
  const TeamTabBar({super.key, required this.teamEntity});
  final TeamEntity teamEntity;

  @override
  State<TeamTabBar> createState() => _TeamTabBarState();
}

class _TeamTabBarState extends State<TeamTabBar>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    tabController = TabController(length: getTabsNum(), vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  int getTabsNum() {
    final count = [
      widget.teamEntity.squad,
      widget.teamEntity.standing,
    ].where((e) => e).length;
    return count + 2;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          dividerColor: Colors.transparent,
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          unselectedLabelStyle: context.regular14White,
          labelStyle: context.regular14White,
          tabAlignment: TabAlignment.center,
          padding: AppPadding.tabBarVertical(context),
          isScrollable: true,
          controller: tabController,
          tabs: [
            if (widget.teamEntity.squad)
              Padding(padding: AppPadding.tabItem, child: Text(t.squadTab)),
            Padding(padding: AppPadding.tabItem, child: Text(t.matches)),
            if (widget.teamEntity.standing)
              Padding(padding: AppPadding.tabItem, child: Text(t.standingTab)),
            Padding(padding: AppPadding.tabItem, child: Text(t.newsTab)),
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
              if (widget.teamEntity.squad)
                TeamSquadView(teamId: widget.teamEntity.teamId),
              TeamMatchesView(teamId: widget.teamEntity.teamId),
              if (widget.teamEntity.standing)
                TeamStandingView(teamId: widget.teamEntity.teamId),
              TeamNewsView(teamId: widget.teamEntity.teamId),
            ],
          ),
        ),
      ],
    );
  }
}
