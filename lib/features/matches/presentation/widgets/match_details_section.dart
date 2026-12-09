import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/features/matches/presentation/widgets/match_details_section_state.dart';
import 'package:live_score_app/features/matches/presentation/manager/match_details_cubit/match_details_cubit.dart';
import 'package:live_score_app/features/matches/presentation/widgets/match_tab_bar.dart';
import 'package:live_score_app/shard/entities/match_entity.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

class MatchDetailsSection extends StatelessWidget {
  const MatchDetailsSection({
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
    final match = context.read<MatchEntity>();

    return Column(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: IconButton(
            onPressed: () => GoRouter.of(context).pop(),
            icon: Icon(Icons.arrow_back, size: context.sp(20)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => GoRouter.of(context).push(
                  AppRouters.teamPage,
                  extra: match.homeTeam,
                ),
                child: SizedBox(
                  width: context.screenWidth / 3.5,
                  child: Column(
                    children: [
                      TeamImage(
                        image: match.homeTeam.teamImage,
                        size: context.rMin(35),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        textAlign: TextAlign.center,
                        match.homeTeam.teamName,
                        style: context.regular14White,
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              BlocBuilder<MatchDetailsCubit, MatchDetailsState>(
                builder: (context, state) {
                  if (state is MatchDetailsSuccess) {
                    final details = state.matchDetails;
                    if (details.isAvailable) {
                      return MatchDetailsSectionState(
                        startTime: details.info.startTime,
                        status: details.matchStatus,
                        minutes: details.minutes,
                        homeTeamGoals: details.homeTeamGoals,
                        awayTeamGoals: details.awayTeamGoals,
                      );
                    }
                    return MatchDetailsSectionState(
                      startTime: match.date,
                      status: match.status,
                      minutes: match.minutes,
                      homeTeamGoals: match.homeTeamGoals,
                      awayTeamGoals: match.awayTeamGoals,
                    );
                  }
                  return Padding(
                    padding: EdgeInsets.only(top: context.h(8)),
                    child: Text('-', style: context.regular14White),
                  );
                },
              ),
              const Spacer(),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => GoRouter.of(context).push(
                  AppRouters.teamPage,
                  extra: match.awayTeam,
                ),
                child: SizedBox(
                  width: context.screenWidth / 3.5,
                  child: Column(
                    children: [
                      TeamImage(
                        image: match.awayTeam.teamImage,
                        size: context.rMin(35),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        textAlign: TextAlign.center,
                        match.awayTeam.teamName,
                        style: context.regular14White,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        MatchTabBar(
          tabController: tabController,
          showLineup: showLineup,
          showStats: showStats,
        ),
      ],
    );
  }
}
