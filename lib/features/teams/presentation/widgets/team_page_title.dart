import 'package:flutter/material.dart';
import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/utils/service_locator.dart';
import 'package:live_score_app/features/fav_teams/presentation/manager/manage_fav_teams_cubit/manage_fav_teams_cubit.dart';
import 'package:live_score_app/features/fav_teams/presentation/manager/manage_fav_teams_cubit/manage_fav_teams_state.dart';
import 'package:live_score_app/features/fav_teams/presentation/widgets/fav_icon.dart';
import 'package:live_score_app/features/search/domain/use_cases/search_use_case.dart';
import 'package:live_score_app/shard/entities/team_entity.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';
import 'package:live_score_app/shard/widgets/circular_flag.dart';
import 'package:live_score_app/shard/widgets/team_identity.dart';

class TeamPageTitle extends StatelessWidget {
  const TeamPageTitle({super.key, required this.team});
  final TeamEntity team;

  Future<void> _openNationalTeam(GoRouter router) async {
    final result = await getIt<SearchUseCase>().execute(
      keyword: team.countryName,
    );
    final nationalTeam = result.fold<TeamEntity?>(
      (failure) => null,
      (searchResult) {
        final matches = searchResult.teamEntity
            .where(
              (item) =>
                  item.isNational &&
                  item.countryId == team.countryId &&
                  item.teamName.trim().toLowerCase() ==
                      team.countryName.trim().toLowerCase(),
            )
            .toList();
        return matches.length == 1 ? matches.first : null;
      },
    );
    if (nationalTeam == null) return;
    router.push(AppRouters.teamPage, extra: nationalTeam);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: context.h(24),
        horizontal: context.w(12),
      ),
      child: Row(
        children: [
          TeamImage(image: team.teamImage, size: context.rMin(60)),
          SizedBox(width: context.w(12)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(team.teamName, style: AppStyles.heading18(context)),
              if ((!team.isNational || team.nationalRank > 0) &&
                  (team.isNational || team.countryName.isNotEmpty))
                TeamIdentity(
                  name: team.isNational
                      ? t.teamRank(rank: team.nationalRank)
                      : team.countryName,
                  leading: team.countryImage.isEmpty
                      ? null
                      : CircularFlag(
                          image: team.countryImage,
                          size: context.rMin(5),
                        ),
                  horizontalPadding: 6,
                  verticalPadding: 2,
                  markGap: 4,
                  textStyle: AppStyles.body10(context),
                  onTap: team.isNational ||
                          team.countryId == 0 ||
                          team.countryName.isEmpty
                      ? null
                      : () => _openNationalTeam(GoRouter.of(context)),
                ),
            ],
          ),
          Spacer(),
          BlocBuilder<ManageFavTeamsCubit, ManageFavTeamsState>(
            builder: (context, state) {
              final isFav =
                  state is GetFavTeamsSuccess &&
                  state.teams.any((item) => item.teamId == team.teamId);
              return FavIcon(
                key: ValueKey(team.teamId),
                team: team,
                isFav: isFav,
              );
            },
          ),
        ],
      ),
    );
  }
}
