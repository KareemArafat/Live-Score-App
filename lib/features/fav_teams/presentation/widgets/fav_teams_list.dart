import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';
import 'package:live_score_app/features/fav_teams/presentation/manager/manage_fav_teams_cubit/manage_fav_teams_cubit.dart';
import 'package:live_score_app/features/fav_teams/presentation/manager/manage_fav_teams_cubit/manage_fav_teams_state.dart';
import 'package:live_score_app/features/fav_teams/presentation/widgets/fav_teams_item.dart';

class FavTeamsList extends StatelessWidget {
  const FavTeamsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ManageFavTeamsCubit, ManageFavTeamsState>(
      builder: (context, state) {
        if (state is GetFavTeamsSuccess) {
          final favTeams = state.teams;
          if (favTeams.isEmpty) {
            return SliverFillRemaining(
              child: Center(
                child: Text(
                  t.noFavoriteTeams,
                  style: AppStyles.body14(context),
                ),
              ),
            );
          }
          return SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: context.rMin(8),
              mainAxisSpacing: context.rMin(8),
            ),
            delegate: SliverChildBuilderDelegate(
              childCount: favTeams.length,
              (context, index) => FavTeamsItem(teamEntity: favTeams[index]),
            ),
          );
        } else {
          return SliverFillRemaining(child: CustomLoadingWidget());
        }
      },
    );
  }
}
