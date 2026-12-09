import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';

class CustomLoadingWidget extends StatelessWidget {
  const CustomLoadingWidget({
    super.key,
    this.size,
    this.width = 2,
    this.withSecColor = false,
  });
  final double? size;
  final double width;
  final bool withSecColor;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        strokeAlign: size ?? context.rMin(6),
        strokeWidth: width,
        backgroundColor: withSecColor
            ? AppColors.secColor1
            : AppColors.baseColor1,
        color: withSecColor ? AppColors.secColor2 : AppColors.baseColor2,
      ),
    );
  }
}
