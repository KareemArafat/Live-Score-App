import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_images.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/features/slider%20menu/presentation/widgets/slider_menu_item.dart';

class SliderMenu extends StatelessWidget {
  const SliderMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.groundColor,
      child: Column(
        children: [
          DrawerHeader(
            margin: EdgeInsets.symmetric(vertical: 20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage(AppImages.player),
                ),
                SizedBox(height: 10),
                Text(
                  'Kareem Arafat',
                  style: AppStyles.heading18.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SliderMenuItem(
            iconData: Icons.notifications,
            tittle: 'Notifications',
            onTap: () => GoRouter.of(context).push(AppRouters.createUserPage),
          ),
          SliderMenuItem(
            iconData: Icons.share,
            tittle: 'Share App',
            onTap: () => shareFn(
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
        ],
      ),
    );
  }
}
