import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_padding.dart';
import 'package:live_score_app/core/widgets/custom_gradient_widget.dart';
import 'package:live_score_app/generated/app_styles.dart';

class CustomEmptyWidget extends StatelessWidget {
  const CustomEmptyWidget({
    super.key,
    required this.message,
    this.icon = Icons.inbox_outlined,
  });

  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppPadding.errorHorizontal(context),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomGradientWidget(
              linearGradient: AppColors.blueGradient,
              child: Icon(icon, size: context.rMin(48)),
            ),
            SizedBox(height: context.h(12)),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.regular14GrayColor,
            ),
          ],
        ),
      ),
    );
  }
}
