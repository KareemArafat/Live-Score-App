import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_entity.dart';
import 'package:live_score_app/shard/widgets/player_image.dart';

class LineupCoach extends StatelessWidget {
  const LineupCoach({
    super.key,
    required this.coachName,
    required this.coachImage,
    required this.coachId,
  });
  final String coachName;
  final String coachImage;
  final int coachId;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.w(12),
        vertical: context.h(8),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: AppColors.blueGradient,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.coach, style: AppStyles.heading16(context)),
          SizedBox(height: context.h(10)),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: coachId == 0
                ? null
                : () => GoRouter.of(context).push(
                    AppRouters.coachPage,
                    extra: CoachEntity(
                      coachId: coachId,
                      coachName: coachImage,
                      coachImage: coachName,
                    ),
                  ),
            child: Row(
              children: [
                SizedBox(
                  width: context.rMin(40),
                  height: context.rMin(40),
                  child: PlayerImage(
                    image: coachName,
                    size: context.rMin(40),
                  ),
                ),
                SizedBox(width: context.w(20)),
                Text(
                  coachImage,
                  style: AppStyles.body14(
                    context,
                  ).copyWith(fontSize: context.sp(16)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
