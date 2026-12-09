import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_error_widget.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';
import 'package:live_score_app/features/players/presentation/manager/player_matches_cubit/player_matches_cubit.dart';
import 'package:live_score_app/features/players/presentation/widgets/player_match_row.dart';
import 'package:live_score_app/shard/entities/player_entity.dart';

class PlayerMatchesView extends StatelessWidget {
  const PlayerMatchesView({super.key, required this.player});
  final PlayerEntity player;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlayerMatchesCubit, PlayerMatchesState>(
      builder: (context, state) {
        if (state is PlayerMatchesSuccess) {
          if (state.games.isEmpty) {
            return Center(
              child: Text(
                t.noMatchesAvailable,
                style: AppStyles.body14(context),
              ),
            );
          }
          return ListView.builder(
            itemCount: state.games.length,
            itemBuilder: (context, index) =>
                PlayerMatchRow(game: state.games[index]),
          );
        } else if (state is PlayerMatchesFailure) {
          return CustomErrorWidget(
            errorMess: state.errorMess,
            onPressed: () => context.read<PlayerMatchesCubit>().getPlayerGames(
              playerId: player.playerId,
            ),
          );
        }
        return const CustomLoadingWidget();
      },
    );
  }
}
