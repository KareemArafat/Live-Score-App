import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_profile_entity.dart';
import 'package:live_score_app/shard/widgets/circular_flag.dart';

class CoachInfoCard extends StatelessWidget {
  const CoachInfoCard({super.key, required this.profile});
  final CoachProfileEntity profile;

  @override
  Widget build(BuildContext context) {
    final String code = getCountryCode(profile.countryId);
    final String countryCode = code.isEmpty
        ? profile.countryCode.isEmpty
              ? profile.countryName
              : profile.countryCode.toUpperCase()
        : code;
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: context.h(18),
        horizontal: context.w(8),
      ),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Text(
                  profile.age == null ? '-' : t.years(age: profile.age!),
                  style: AppStyles.heading16(context),
                ),
                SizedBox(height: context.h(4)),
                Text(profile.birthdate, style: AppStyles.grayBody12(context)),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularFlag(
                      image: getCountryImage(profile.countryId),
                      size: context.rMin(10),
                    ),
                    SizedBox(width: context.w(6)),
                    Text(countryCode, style: AppStyles.heading16(context)),
                  ],
                ),
                SizedBox(height: context.h(4)),
                Text(t.country, style: AppStyles.grayBody12(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
