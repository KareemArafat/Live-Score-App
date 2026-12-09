import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/utils/app_const.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/core/utils/shard_pref.dart';
import 'package:live_score_app/core/widgets/custom_gradient_border.dart';
import 'package:live_score_app/core/widgets/custom_gradient_widget.dart';
import 'package:live_score_app/features/fav_teams/presentation/manager/manage_fav_teams_cubit/manage_fav_teams_cubit.dart';
import 'package:live_score_app/features/profile/domain/entities/user_entity.dart';
import 'package:live_score_app/features/slider_menu/presentation/widgets/reset_dialog.dart';
import 'package:live_score_app/features/slider_menu/presentation/widgets/slider_menu_item.dart';
import 'package:live_score_app/shard/entities/team_entity.dart';
import 'package:live_score_app/shard/widgets/user_image.dart';

class SliderMenu extends StatelessWidget {
  const SliderMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Hive.box<UserEntity>(AppConst.kUser).get(AppConst.kUser);

    Future<void> resetApp() async {
      final GoRouter router = GoRouter.of(context);
      final ManageFavTeamsCubit favTeamsCubit = context
          .read<ManageFavTeamsCubit>();
      await Hive.box<TeamEntity>(AppConst.kFavTeam).clear();
      await Hive.box<UserEntity>(AppConst.kUser).clear();
      await ShardPref.clearData();
      favTeamsCubit.getFavTeams();
      router.go(AppRouters.createUserPage);
    }

    return Drawer(
      backgroundColor: AppColors.groundColor,
      shadowColor: AppColors.baseColor1,
      width: context.w(250),
      child: SafeArea(
        child: ListView(
          children: [
            SizedBox(height: context.h(24)),
            Center(
              child: CustomGradientBorder(
                height: context.rMin(100),
                border: 100,
                linearGradient: AppColors.blueGradient,
                child: UserImage(image: user?.image ?? ''),
              ),
            ),
            SizedBox(height: context.h(12)),
            Text(
              user?.name ?? '',
              style: AppStyles.heading16(
                context,
              ).copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.h(12)),
            CustomGradientWidget(
              child: Divider(thickness: 2, endIndent: 50, indent: 50),
            ),
            SizedBox(height: context.h(12)),
            SliderMenuItem(
              iconData: Icons.notifications,
              tittle: 'Notifications',
              onTap: () {},
            ),
            SliderMenuItem(
              iconData: Icons.share,
              tittle: 'Share App',
              onTap: () => shareItem(
                url:
                    'The best live score app is here! ⚽\n\n'
                    'https://github.com/KareemArafat/Live-score',
              ),
            ),
            SliderMenuItem(
              iconData: Icons.support_agent,
              tittle: 'Contact US',
              onTap: () => GoRouter.of(context).push(AppRouters.contactUsPage),
            ),
            SliderMenuItem(
              iconData: Icons.restart_alt,
              tittle: 'Reset',
              onTap: () => showDialog(
                context: context,
                builder: (dialogContext) => ResetDialog(onConfirm: resetApp),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
