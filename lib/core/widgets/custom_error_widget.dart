import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_padding.dart';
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
      child: Padding(
        padding: AppPadding.errorHorizontal(context),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: context.rMin(48),
              color: AppColors.secColor2,
            ),
            SizedBox(height: context.h(12)),
            Text(
              errorMess,
              textAlign: TextAlign.center,
              style: context.regular14White.copyWith(color: textColor),
            ),
            if (onPressed != null) ...[
              SizedBox(height: context.h(8)),
              IconButton(
                onPressed: onPressed,
                icon: const Icon(Icons.refresh),
                iconSize: context.rMin(32),
                color: AppColors.secColor2,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
