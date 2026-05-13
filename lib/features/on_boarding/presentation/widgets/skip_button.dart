import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_styles.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({super.key, required this.onTap});
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(25);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: context.w(20)),
      decoration: BoxDecoration(
        gradient: AppColors.blueGradient,
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: AppColors.baseColor2.withAlpha(120),
            blurRadius: 30,
            spreadRadius: 3,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Container(
            height: context.h(40),
            padding: EdgeInsets.symmetric(horizontal: context.w(12)),
            child: Center(
              child: Text('Skip', style: AppStyles.body14(context)),
            ),
          ),
        ),
      ),
    );
  }
}
