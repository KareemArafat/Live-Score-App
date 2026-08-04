import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/shard/entities/match_entity.dart';
import 'package:live_score_app/shard/widgets/match_result_row_state.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

class MatchResultRow extends StatelessWidget {
  const MatchResultRow({super.key, required this.matchEntity});
  final MatchEntity matchEntity;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          GoRouter.of(context).push(AppRouters.matchPage, extra: matchEntity),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(8),
          vertical: context.rMin(12),
        ),
        child: Row(
          children: [
            TeamImage(
              image: matchEntity.homeTeam.teamImage,
              size: context.rMin(16),
            ),
            SizedBox(width: context.w(6)),
            Expanded(
              child: Text(
                matchEntity.homeTeam.teamName,
                style: AppStyles.body10(context),
              ),
            ),
            MatchResultRowState(matchEntity: matchEntity),
            Expanded(
              child: Text(
                textAlign: TextAlign.right,
                matchEntity.awayTeam.teamName,
                style: AppStyles.body10(context),
              ),
            ),
            SizedBox(width: context.w(6)),
            TeamImage(
              image: matchEntity.awayTeam.teamImage,
              size: context.rMin(16),
            ),
          ],
        ),
      ),
    );
  }
}
