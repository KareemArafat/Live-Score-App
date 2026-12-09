import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/utils/service_locator.dart';
import 'package:live_score_app/core/widgets/custom_app_bar.dart';
import 'package:live_score_app/core/widgets/custom_error_widget.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';
import 'package:live_score_app/core/widgets/custom_scaffold.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_entity.dart';
import 'package:live_score_app/features/coaches/domain/use_cases/get_coach_profile_use_case.dart';
import 'package:live_score_app/features/coaches/presentation/manager/coach_profile_cubit/coach_profile_cubit.dart';
import 'package:live_score_app/features/coaches/presentation/widgets/coach_career_view.dart';
import 'package:live_score_app/features/coaches/presentation/widgets/coach_info_card.dart';
import 'package:live_score_app/features/coaches/presentation/widgets/coach_page_title.dart';

class CoachPage extends StatelessWidget {
  const CoachPage({super.key, required this.coach});
  final CoachEntity coach;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CoachProfileCubit(getIt<GetCoachProfileUseCase>())
        ..getCoachProfile(coachId: coach.coachId),
      child: CustomScaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(child: CustomAppBar()),
            SliverToBoxAdapter(child: CoachPageTitle(coach: coach)),
          ],
          body: BlocBuilder<CoachProfileCubit, CoachProfileState>(
            builder: (context, state) {
              if (state is CoachProfileFailure) {
                return CustomErrorWidget(
                  errorMess: state.errorMess,
                  onPressed: () =>
                      context.read<CoachProfileCubit>().getCoachProfile(
                        coachId: coach.coachId,
                      ),
                );
              }
              if (state is! CoachProfileSuccess) {
                return const CustomLoadingWidget();
              }
              final profile = state.profile;
              return ListView(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(8),
                  vertical: context.rMin(8),
                ),
                children: [
                  CoachInfoCard(profile: profile),
                  SizedBox(height: context.h(20)),
                  CoachCareerView(profile: profile),
                  SizedBox(height: context.h(24)),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
