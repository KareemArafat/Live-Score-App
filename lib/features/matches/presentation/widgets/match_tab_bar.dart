import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/generated/app_styles.dart';

class MatchTabBar extends StatelessWidget {
  const MatchTabBar({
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
    return TabBar(
      dividerColor: Colors.transparent,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      unselectedLabelStyle: context.regular12GrayColor,
      labelStyle: context.regular12White,
      tabAlignment: TabAlignment.center,
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      isScrollable: true,
      controller: tabController,
      tabs: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text(' ${t.eventsTab} '),
        ),
        if (showLineup)
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(' ${t.lineupTab} '),
          ),
        if (showStats)
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(' ${t.statsTab} '),
          ),
      ],
      indicator: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.white, width: 2),
      ),
    );
  }
}
