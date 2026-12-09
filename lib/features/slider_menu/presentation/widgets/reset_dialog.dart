import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_animated_button.dart';
import 'package:live_score_app/core/widgets/custom_gradient_border.dart';

class ResetDialog extends StatelessWidget {
  const ResetDialog({super.key, required this.onConfirm});
  final void Function() onConfirm;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: CustomGradientBorder(
        border: 25,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: context.w(16),
            vertical: context.h(16),
          ),
          decoration: BoxDecoration(
            color: AppColors.groundColor,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.restart_alt,
                color: AppColors.baseColor1,
                size: context.rMin(26),
              ),
              SizedBox(height: context.h(10)),
              Text('Reset App', style: AppStyles.heading16(context)),
              SizedBox(height: context.h(8)),
              Text(
                'This will delete your profile and your favourite teams, '
                'and you will start again from creating your user.',
                style: AppStyles.grayBody12(context),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: context.h(18)),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: context.w(8)),
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(100),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(100),
                          onTap: () => Navigator.of(context).pop(),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: context.h(10),
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              border: Border.all(
                                color: AppColors.grayColor,
                                width: 1,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'Cancel',
                                style: AppStyles.grayBody12(context),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: CustomAnimatedButton(
                      widget: Center(
                        child: Text(
                          'Reset',
                          style: AppStyles.body12(context),
                        ),
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        onConfirm();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
