import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/utils/service_locator.dart';
import 'package:live_score_app/core/widgets/custom_app_bar.dart';
import 'package:live_score_app/core/widgets/custom_scaffold.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_more_team_matches_use_case.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_news_use_case.dart';
import 'package:live_score_app/features/teams/presentation/manager/team_news_cubit/team_news_cubit.dart';
import 'package:live_score_app/shard/entities/team_entity.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_matches_use_case.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_squad_use_case.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_standing_use_case.dart';
import 'package:live_score_app/features/teams/presentation/manager/team_matches_cubit/team_matches_cubit.dart';
import 'package:live_score_app/features/teams/presentation/manager/team_squad_cubit/team_squad_cubit.dart';
import 'package:live_score_app/features/teams/presentation/manager/team_standing_cubit/team_standing_cubit.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_page_title.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_tab_bar.dart';

class TeamPage extends StatelessWidget {
  const TeamPage({super.key, required this.teamEntity});
  final TeamEntity teamEntity;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => TeamSquadCubit(getIt<GetTeamSquadUseCase>()),
        ),
        BlocProvider(
          create: (context) => TeamMatchesCubit(
            getIt<GetTeamMatchesUseCase>(),
            getIt<GetMoreTeamMatchesUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) =>
              TeamStandingCubit(getIt<GetTeamStandingUseCase>()),
        ),
        BlocProvider(
          create: (context) => TeamNewsCubit(getIt<GetTeamNewsUseCase>()),
        ),
      ],
      child: CustomScaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(child: CustomAppBar()),
            SliverToBoxAdapter(child: TeamPageTitle(team: teamEntity)),
          ],
          body: TeamTabBar(teamEntity: teamEntity),
        ),
      ),
    );
  }
}
