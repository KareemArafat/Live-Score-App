import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/utils/service_locator.dart';
import 'package:live_score_app/core/widgets/custom_app_bar.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';
import 'package:live_score_app/core/widgets/custom_scaffold.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_more_team_matches_use_case.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_competitor_use_case.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_news_use_case.dart';
import 'package:live_score_app/features/teams/presentation/manager/team_news_cubit/team_news_cubit.dart';
import 'package:live_score_app/shared/entities/team_entity.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_matches_use_case.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_squad_use_case.dart';
import 'package:live_score_app/features/teams/domain/use_cases/get_team_standing_use_case.dart';
import 'package:live_score_app/features/teams/presentation/manager/team_matches_cubit/team_matches_cubit.dart';
import 'package:live_score_app/features/teams/presentation/manager/team_squad_cubit/team_squad_cubit.dart';
import 'package:live_score_app/features/teams/presentation/manager/team_standing_cubit/team_standing_cubit.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_page_title.dart';
import 'package:live_score_app/features/teams/presentation/widgets/team_tab_bar.dart';

class TeamPage extends StatefulWidget {
  const TeamPage({super.key, required this.teamEntity});
  final TeamEntity teamEntity;

  @override
  State<TeamPage> createState() => _TeamPageState();
}

class _TeamPageState extends State<TeamPage> {
  TeamEntity? _resolvedTeam;
  bool _resolving = false;

  bool get _needsResolve =>
      widget.teamEntity.countryId == 0 && widget.teamEntity.countryName.isEmpty;

  @override
  void initState() {
    super.initState();
    if (_needsResolve) {
      _resolving = true;
      _resolveTeam();
    }
  }

  Future<void> _resolveTeam() async {
    final result = await getIt<GetTeamCompetitorUseCase>().execute(
      teamId: widget.teamEntity.teamId,
    );
    if (!mounted) return;
    setState(() {
      _resolving = false;
      _resolvedTeam = result.fold((failure) => null, (team) => team);
    });
  }

  @override
  Widget build(BuildContext context) {
    final teamEntity = _resolvedTeam ?? widget.teamEntity;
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
          body: _resolving
              ? const CustomLoadingWidget()
              : TeamTabBar(teamEntity: teamEntity),
        ),
      ),
    );
  }
}
