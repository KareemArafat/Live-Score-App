import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_gradient_border.dart';
import 'package:live_score_app/features/profile/presentation/manager/profile%20cubit/profile_cubit.dart';

class UserNameTextField extends StatelessWidget {
  const UserNameTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final ProfileFailure? failure = state is ProfileFailure ? state : null;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomGradientBorder(
              border: 100,
              width: context.w(300),
              linearGradient: failure != null
                  ? const LinearGradient(
                      colors: [Colors.redAccent, Colors.redAccent],
                    )
                  : AppColors.blueGradient,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: context.w(15)),
                child: TextField(
                  style: AppStyles.body12(context),
                  cursorHeight: context.h(30),
                  onChanged: (value) =>
                      context.read<ProfileCubit>().updateName(name: value),
                  maxLength: 20,
                  buildCounter:
                      (
                        context, {
                        required int currentLength,
                        required bool isFocused,
                        required int? maxLength,
                      }) => null,
                  cursorColor: AppColors.baseColor1,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: t.userName,
                    hintStyle: AppStyles.grayBody12(context),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: context.h(16),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: context.h(6)),
            Text(
              failure?.errMess ?? ' ',
              style: AppStyles.body12(
                context,
              ).copyWith(color: Colors.redAccent),
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
    );
  }
}
