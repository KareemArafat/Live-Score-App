import 'package:live_score_app/core/theme/app_padding.dart';
import 'package:flutter/cupertino.dart';
import 'package:live_score_app/features/day_matches/presentation/widgets/league_title.dart';
import 'package:live_score_app/shared/entities/match_entity.dart';
import 'package:live_score_app/shared/widgets/match_result_row.dart';

class LeagueDayMatchesList extends StatelessWidget {
  const LeagueDayMatchesList({super.key, required this.leagueMatches});
  final List<MatchEntity> leagueMatches;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: AppPadding.listBottom(context),
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: leagueMatches.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return LeagueTitle(
            name: leagueMatches.first.leagueName,
            image: leagueMatches.first.leagueImage,
          );
        }
        return MatchResultRow(matchEntity: leagueMatches[index - 1]);
      },
    );
  }
}
