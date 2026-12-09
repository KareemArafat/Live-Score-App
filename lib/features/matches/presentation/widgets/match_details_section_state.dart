import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_gradient_border.dart';
import 'package:live_score_app/shared/entities/match_status.dart';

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
    final String day = _relativeDay(matchTimeFormat?.toLocal());

    return matchStatus.circleActive!
        ? Row(
            children: [
              SizedBox(
                width: context.w(40),
                child: Text(
                  textAlign: TextAlign.center,
                  homeTeamGoals.toString(),
                  style: context.regular14White.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              CustomGradientBorder(
                linearGradient: AppColors.greenGradient,
                border: 100,
                height: context.rMin(40),
                width: context.rMin(40),
                child: Center(
                  child: Text(matchStatus.text!, style: context.regular12White),
                ),
              ),
              SizedBox(
                width: context.w(40),
                child: Text(
                  textAlign: TextAlign.center,
                  awayTeamGoals.toString(),
                  style: context.regular14White.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          )
        : Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: context.rMin(35),
                child: Center(
                  child: Text(
                    matchStatus.text!,
                    style: context.regular12GrayColor,
                  ),
                ),
              ),
              if (day.isNotEmpty) ...[
                const SizedBox(height: 5),
                Text(day, style: context.regular12GrayColor),
              ],
            ],
          );
  }

  String _relativeDay(DateTime? date) {
    if (date == null) return '';
    final DateTime now = DateTime.now();
    final int difference = DateTime.utc(
      date.year,
      date.month,
      date.day,
    ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
    if (difference < 0) return '';
    if (difference == 0) return 'Today';
    if (difference == 1) return 'Tomorrow';
    return '$difference days';
  }
}
