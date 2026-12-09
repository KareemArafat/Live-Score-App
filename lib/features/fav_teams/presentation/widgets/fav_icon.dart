import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/features/fav_teams/presentation/manager/manage_fav_teams_cubit/manage_fav_teams_cubit.dart';
import 'package:live_score_app/shared/entities/team_entity.dart';
import 'package:live_score_app/core/widgets/custom_gradient_widget.dart';

class FavIcon extends StatelessWidget {
  const FavIcon({super.key, required this.team, required this.isFav});
  final TeamEntity team;
  final bool isFav;

  @override
  Widget build(BuildContext context) {
    final favCubit = context.read<ManageFavTeamsCubit>();
    return CustomGradientWidget(
      linearGradient: AppColors.blueGradient,
      child: IconButton(
        onPressed: () async {
          if (isFav) {
            await favCubit.removeFavTeam(team: team);
          } else {
            await favCubit.addFavTeam(team: team);
          }
        },
        icon: Icon(isFav ? Icons.star_rounded : Icons.star_border_rounded),
        iconSize: 30,
      ),
    );
  }
}
