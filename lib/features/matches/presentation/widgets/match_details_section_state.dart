import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_gradient_border.dart';
import 'package:live_score_app/shard/entities/match_status.dart';

class MatchDetailsSectionState extends StatelessWidget {
  const MatchDetailsSectionState({
    super.key,
    required this.startTime,
    required this.status,
    required this.minutes,
    required this.homeTeamGoals,
    required this.awayTeamGoals,
  });
  final String startTime;
  final String status;
  final int? minutes;
  final int homeTeamGoals;
  final int awayTeamGoals;

  @override
  Widget build(BuildContext context) {
    final matchTimeFormat = DateTime.tryParse(startTime);
    final matchTime = matchTimeFormat == null
        ? ''
        : DateFormat('h:mm a').format(matchTimeFormat.toLocal());
    final matchStatus = MatchStatus()
      ..getMatchStatus(status, minutes, matchTime);

    return matchStatus.circleActive!
        ? Row(
            children: [
              SizedBox(
                width: context.w(40),
                child: Text(
                  textAlign: TextAlign.center,
                  homeTeamGoals.toString(),
                  style: AppStyles.body14(
                    context,
                  ).copyWith(fontWeight: FontWeight.w500),
                ),
              ),
              CustomGradientBorder(
                linearGradient: AppColors.greenGradient,
                border: 100,
                height: context.rMin(40),
                width: context.rMin(40),
                child: Center(
                  child: Text(
                    matchStatus.text!,
                    style: AppStyles.body12(context),
                  ),
                ),
              ),
              SizedBox(
                width: context.w(40),
                child: Text(
                  textAlign: TextAlign.center,
                  awayTeamGoals.toString(),
                  style: AppStyles.body14(
                    context,
                  ).copyWith(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          )
        : Text(matchStatus.text!, style: AppStyles.grayBody12(context));
  }
}
