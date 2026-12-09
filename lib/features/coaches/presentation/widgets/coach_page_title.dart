import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_entity.dart';
import 'package:live_score_app/features/coaches/presentation/manager/coach_profile_cubit/coach_profile_cubit.dart';
import 'package:live_score_app/shard/widgets/player_image.dart';
import 'package:live_score_app/shard/widgets/team_identity.dart';

class CoachPageTitle extends StatelessWidget {
  const CoachPageTitle({super.key, required this.coach});
  final CoachEntity coach;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoachProfileCubit, CoachProfileState>(
      builder: (context, state) {
        final profile = state is CoachProfileSuccess ? state.profile : null;
        final String name = profile == null || profile.coachName.isEmpty
            ? coach.coachName
            : profile.coachName;
        final String image = profile == null
            ? coach.coachImage
            : profile.coachImage;
        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: context.h(24),
            horizontal: context.w(12),
          ),
          child: Row(
            children: [
              PlayerImage(image: image, size: context.rMin(60)),
              SizedBox(width: context.w(12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppStyles.heading18(context)),
                    if (profile != null) ...[
                      SizedBox(height: context.h(8)),
                      Row(
                        children: [
                          Flexible(
                            child: TeamIdentity(
                              name: profile.clubName,
                              image: profile.clubImage,
                              onTap: profile.clubId == 0
                                  ? null
                                  : () => GoRouter.of(context).push(
                                      AppRouters.teamPage,
                                      extra: teamEntityOf(
                                        id: profile.clubId,
                                        name: profile.clubName,
                                        image: profile.clubImage,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
