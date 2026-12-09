import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/features/leagues/presentation/views/league_details_page.dart';
import 'package:live_score_app/features/leagues/presentation/widgets/league_season.dart';
import 'package:live_score_app/shared/widgets/team_image.dart';

class LeaguePageTitle extends StatelessWidget {
  const LeaguePageTitle({super.key});

  @override
  Widget build(BuildContext context) {
    final leagueEntity = context.read<LeagueEntityProvider>().leagueEntity;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: context.h(24),
        horizontal: context.w(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              TeamImage(
                image: leagueEntity.leagueImage,
                size: context.rMin(60),
              ),
              SizedBox(width: context.w(12)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    leagueNameSplit(leagueEntity.leagueName),
                    style: context.medium18White,
                  ),
                  Text(
                    leagueEntity.isNational
                        ? t.international
                        : leagueEntity.countryName,
                    style: context.regular12GrayColor,
                  ),
                ],
              ),
            ],
          ),
          Align(alignment: Alignment.centerRight, child: LeagueSeason()),
        ],
      ),
    );
  }
}
