import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/players/domain/entities/player_game_entity.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

class PlayerMatchRow extends StatelessWidget {
  const PlayerMatchRow({super.key, required this.game});
  final PlayerGameEntity game;

  static const List<String> months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  String get dateText {
    final date = game.startTime;
    if (date == null) return '';
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final bool isHome = game.teamId == game.homeTeamId;
    final int teamScore = isHome ? game.homeScore : game.awayScore;
    final int otherScore = isHome ? game.awayScore : game.homeScore;
    final bool hasScore = teamScore >= 0 && otherScore >= 0;
    final String result = !hasScore
        ? ''
        : teamScore > otherScore
        ? 'W'
        : teamScore == otherScore
        ? 'D'
        : 'L';
    final String score = hasScore ? '$teamScore - $otherScore' : '';
    final String teamName = isHome ? game.homeTeamName : game.awayTeamName;
    final String teamImage = isHome ? game.homeTeamImage : game.awayTeamImage;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.w(8),
        vertical: context.rMin(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(dateText, style: AppStyles.grayBody10(context)),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(10),
                  vertical: context.h(3),
                ),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  game.competitionName.toUpperCase(),
                  style: AppStyles.grayBody10(context),
                ),
              ),
            ],
          ),
          SizedBox(height: context.h(6)),
          Row(
            children: [
              TeamImage(image: teamImage, size: context.rMin(30)),
              SizedBox(width: context.w(10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(teamName, style: AppStyles.heading16(context)),
                    SizedBox(height: context.h(2)),
                    Row(
                      children: [
                        if (result.isNotEmpty)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.w(6),
                              vertical: context.h(1),
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white10,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              result,
                              style: AppStyles.body10(context),
                            ),
                          ),
                        if (result.isNotEmpty) SizedBox(width: context.w(6)),
                        if (score.isNotEmpty)
                          Text(score, style: AppStyles.body12(context)),
                      ],
                    ),
                  ],
                ),
              ),
              if (game.minutes.isNotEmpty) ...[
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.w(8),
                    vertical: context.h(3),
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white24),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    "${game.minutes}'",
                    style: AppStyles.body10(context),
                  ),
                ),
                SizedBox(width: context.w(6)),
              ],
              if (game.rating != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.w(10),
                    vertical: context.h(3),
                  ),
                  decoration: BoxDecoration(
                    color: ratingColor(context),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    game.rating!.toStringAsFixed(1),
                    style: AppStyles.blockBody12(context).copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Color ratingColor(BuildContext context) {
    final String hex = game.ratingColor.replaceFirst('#', '');
    if (hex.length != 6) return Colors.orange;
    final int? value = int.tryParse(hex, radix: 16);
    if (value == null) return Colors.orange;
    return Color(0xFF000000 | value);
  }
}
