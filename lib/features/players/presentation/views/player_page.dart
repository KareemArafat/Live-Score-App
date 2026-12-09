import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/utils/service_locator.dart';
import 'package:live_score_app/core/widgets/custom_app_bar.dart';
import 'package:live_score_app/core/widgets/custom_scaffold.dart';
import 'package:live_score_app/features/players/domain/use_cases/get_player_games_use_case.dart';
import 'package:live_score_app/features/players/domain/use_cases/get_player_profile_use_case.dart';
import 'package:live_score_app/features/players/presentation/manager/player_matches_cubit/player_matches_cubit.dart';
import 'package:live_score_app/features/players/presentation/manager/player_profile_cubit/player_profile_cubit.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_page_title.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_tab_bar.dart';
import 'package:live_score_app/shared/entities/player_entity.dart';

class PlayerPage extends StatelessWidget {
  const PlayerPage({super.key, required this.player});
  final PlayerEntity player;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              PlayerProfileCubit(getIt<GetPlayerProfileUseCase>()),
        ),
        BlocProvider(
          create: (context) =>
              PlayerMatchesCubit(getIt<GetPlayerGamesUseCase>()),
        ),
      ],
      child: CustomScaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(child: CustomAppBar()),
            SliverToBoxAdapter(child: PlayerPageTitle(player: player)),
          ],
          body: PlayerTabBar(player: player),
        ),
      ),
    );
  }
}
