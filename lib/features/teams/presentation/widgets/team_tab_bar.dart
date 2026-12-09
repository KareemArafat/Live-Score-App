import 'package:flutter/material.dart';
import 'package:live_score_app/core/localization/translations.dart';
import 'package:live_score_app/core/widgets/custom_tab_bar_view.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_matches_view.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_news_view.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_squad_view.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_standing_view.dart';
import 'package:live_score_app/shared/entities/team_entity.dart';

class TeamTabBar extends StatelessWidget {
  const TeamTabBar({super.key, required this.teamEntity});
  final TeamEntity teamEntity;

  @override
  Widget build(BuildContext context) {
    return CustomTabBarView(
      tabs: [
        if (teamEntity.squad) t.squadTab,
        t.matchesTab,
        if (teamEntity.standing) t.standingTab,
        t.newsTab,
      ],
      views: [
        if (teamEntity.squad) TeamSquadView(teamId: teamEntity.teamId),
        TeamMatchesView(teamId: teamEntity.teamId),
        if (teamEntity.standing) TeamStandingView(teamId: teamEntity.teamId),
        TeamNewsView(teamId: teamEntity.teamId),
      ],
    );
  }
}
