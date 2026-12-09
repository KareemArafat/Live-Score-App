import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_images.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/core/utils/service_locator.dart';
import 'package:live_score_app/core/widgets/custom_scaffold.dart';
import 'package:live_score_app/features/profile/domain/use%20cases/create_user_use_case.dart';
import 'package:live_score_app/features/profile/presentation/manager/profile%20cubit/profile_cubit.dart';
import 'package:live_score_app/features/profile/presentation/widgets/join_button.dart';
import 'package:live_score_app/features/profile/presentation/widgets/user_images_list.dart';
import 'package:live_score_app/features/profile/presentation/widgets/user_name_text_field.dart';

class CreateUserPage extends StatelessWidget {
  const CreateUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(getIt<CreateUserUseCase>()),
      child: CustomScaffold(
        resizeToAvoidBottomInset: true,
        body: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: IntrinsicHeight(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SizedBox(width: context.w(12)),
                        Image.asset(
                          AppImages.logo,
                          fit: BoxFit.contain,
                          height: context.rMin(15),
                        ),
                        SizedBox(width: context.w(10)),
                        Text(t.appName, style: context.medium16White),
                      ],
                    ),
                    const Spacer(flex: 2),
                    UserImagesList(),
                    const Spacer(flex: 2),
                    UserNameTextField(),
                    const Spacer(flex: 3),
                    JoinButton(),
                    const Spacer(flex: 3),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
