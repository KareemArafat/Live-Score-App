import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/shared/entities/league_entity.dart';
import 'package:live_score_app/shared/widgets/team_image.dart';

class AllLeaguesListItem extends StatelessWidget {
  const AllLeaguesListItem({super.key, required this.leagueEntity});
  final LeagueEntity leagueEntity;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: () =>
          GoRouter.of(context).push(AppRouters.leaguePage, extra: leagueEntity),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(16),
          vertical: context.rMin(12),
        ),
        child: Row(
          children: [
            TeamImage(image: leagueEntity.leagueImage, size: context.rMin(30)),
            SizedBox(width: context.w(12)),
            Text(leagueEntity.leagueName, style: context.medium16White),
          ],
        ),
      ),
    );
  }
}
