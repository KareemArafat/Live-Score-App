import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/utils/enums.dart';
import 'package:live_score_app/features/matches/domain/entities/match_details_entity/match_details_entity.dart';
import 'package:live_score_app/features/matches/presentation/manager/match_details_cubit/match_details_cubit.dart';
import 'package:live_score_app/features/matches/presentation/widgets/match_details_section.dart';
import 'package:live_score_app/features/matches/presentation/widgets/match_tab_bar_view.dart';
import 'package:live_score_app/shard/entities/match_entity.dart';
import 'package:provider/provider.dart';

class MatchPageBody extends StatefulWidget {
  const MatchPageBody({super.key});

  @override
  State<MatchPageBody> createState() => _MatchPageBodyState();
}

class _MatchPageBodyState extends State<MatchPageBody>
    with TickerProviderStateMixin {
  late TabController tabController;
  late MatchEntity match;
  int tabsCount = 1;

  @override
  void initState() {
    super.initState();
    match = context.read<MatchEntity>();
    tabsCount = matchTabsCount(null);
    tabController = TabController(length: tabsCount, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  int matchTabsCount(MatchDetailsEntity? details) {
    int count = 1;
    if (matchShowsLineup(details)) count++;
    if (matchShowsStats(details)) count++;
    return count;
  }

  bool matchShowsLineup(MatchDetailsEntity? details) {
    if (details == null || !details.isAvailable) return false;
    return details.homeLineUp != null || details.awayLineUp != null;
  }

  bool matchShowsStats(MatchDetailsEntity? details) {
    final String status = details == null || details.matchStatus.isEmpty
        ? match.status
        : details.matchStatus;
    if (status == MatchStatusEnum.scheduled.value) return false;
    return match.matchHasStats;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MatchDetailsCubit, MatchDetailsState>(
      builder: (context, state) {
        final details = state is MatchDetailsSuccess ? state.matchDetails : null;
        final int count = matchTabsCount(details);
        if (count != tabsCount) {
          final previous = tabController;
          tabsCount = count;
          tabController = TabController(length: count, vsync: this);
          WidgetsBinding.instance.addPostFrameCallback((_) => previous.dispose());
        }
        final bool showLineup = matchShowsLineup(details);
        final bool showStats = matchShowsStats(details);
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            MatchDetailsSection(
              tabController: tabController,
              showLineup: showLineup,
              showStats: showStats,
            ),
            MatchTabBarView(
              tabController: tabController,
              showLineup: showLineup,
              showStats: showStats,
            ),
          ],
        );
      },
    );
  }
}
