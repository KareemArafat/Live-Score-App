import 'package:live_score_app/core/theme/app_padding.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/generated/app_styles.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({
    super.key,
    required this.errorMess,
    this.onPressed,
    this.textColor,
  });
  final String errorMess;
  final Function()? onPressed;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: AppPadding.errorHorizontal(context),
            child: Text(
              textAlign: TextAlign.center,
              errorMess,
              style: context.regular14White.copyWith(color: textColor),
            ),
          ),
          IconButton(
            disabledColor: AppColors.secColor2,
            onPressed: onPressed,
            icon: Icon(Icons.refresh),
            iconSize: context.rMin(35),
            color: AppColors.secColor2,
          ),
        ],
      ),
    );
  }
}
