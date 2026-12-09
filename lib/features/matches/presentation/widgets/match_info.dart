import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_images.dart';
import 'package:live_score_app/features/matches/domain/entities/match_details_entity/match_info_entity.dart';
import 'package:live_score_app/features/matches/presentation/widgets/match_info_item.dart';

class MatchInfo extends StatelessWidget {
  const MatchInfo({super.key, required this.matchInfoEntity});
  final MatchInfoEntity matchInfoEntity;

  @override
  Widget build(BuildContext context) {
    final String startTime = formatStartTime(matchInfoEntity.startTime);
    final String leagueName = matchInfoEntity.leagueName;
    final String venueName = matchInfoEntity.venueName ?? '';
    final String officialName = matchInfoEntity.officialName ?? '';
    if (startTime.isEmpty &&
        leagueName.isEmpty &&
        venueName.isEmpty &&
        officialName.isEmpty) {
      return const SizedBox.shrink();
    }
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.blueGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          if (startTime.isNotEmpty)
            MatchInfoItem(image: AppImages.schedule, infoText: startTime),
          if (leagueName.isNotEmpty)
            MatchInfoItem(
              image: matchInfoEntity.leagueImage,
              infoText: leagueName,
              isLeague: true,
            ),
          if (venueName.isNotEmpty)
            MatchInfoItem(image: AppImages.stadium, infoText: venueName),
          if (officialName.isNotEmpty)
            MatchInfoItem(image: AppImages.referee, infoText: officialName),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  String formatStartTime(String startTime) {
    final dateTime = DateTime.tryParse(startTime);
    if (dateTime == null) return '';
    return DateFormat('d MMM, h:mm a').format(dateTime.toLocal());
  }
}
