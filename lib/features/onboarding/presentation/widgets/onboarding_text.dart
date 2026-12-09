import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_gradient_widget.dart';

class OnboardingText extends StatelessWidget {
  OnboardingText({super.key, required this.index, required this.isOut});
  final int index;
  final bool isOut;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedSlide(
            offset: isOut ? Offset(-1.5, 0) : Offset.zero,
            duration: Duration(milliseconds: 300),
            child: Row(
              children: [
                Text(titles[index], style: AppStyles.heading20(context)),
                if (index == 0)
                  CustomGradientWidget(
                    child: Text(
                      t.livescore,
                      style: AppStyles.heading22(context),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: context.h(12)),
          AnimatedSlide(
            offset: isOut ? Offset(1.5, 0) : Offset.zero,
            duration: Duration(milliseconds: 300),
            child: Text(descriptions[index], style: AppStyles.body14(context)),
          ),
        ],
      ),
    );
  }

  final List<String> titles = [
    t.welcome,
    t.realtimeTitle,
    t.favoritesTitle,
  ];

  final List<String> descriptions = [
    t.welcomeBody,
    t.realtimeBody,
    t.favoritesBody,
  ];
}
