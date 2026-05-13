import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/features/on_boarding/presentation/views/on_boarding_first_view.dart';
import 'package:live_score_app/features/on_boarding/presentation/views/on_boarding_second_view.dart';
import 'package:live_score_app/features/on_boarding/presentation/views/on_boarding_third_view.dart';
import 'package:live_score_app/features/on_boarding/presentation/widgets/next_button.dart';
import 'package:live_score_app/features/on_boarding/presentation/widgets/onboarding_indicator.dart';
import 'package:live_score_app/features/on_boarding/presentation/widgets/skip_button.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  int currentPage = 0;
  PageController controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentGeometry.center,
      children: [
        PageView(
          controller: controller,
          onPageChanged: (value) {
            setState(() {
              currentPage = value;
            });
          },
          children: [
            OnBoardingFirstView(),
            OnBoardingSecondView(),
            OnBoardingThirdView(),
          ],
        ),
        Positioned(
          bottom: 50,
          child: Column(
            children: [
              Row(
                children: [
                  OnboardingIndicator(isActive: currentPage == 0),
                  OnboardingIndicator(isActive: currentPage == 1),
                  OnboardingIndicator(isActive: currentPage == 2),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                width: context.screenWidth,
                child: Row(
                  children: [
                    SkipButton(
                      onTap: () => GoRouter.of(
                        context,
                      ).pushReplacement(AppRouters.createUserPage),
                    ),
                    Spacer(),
                    NextButton(
                      onTap: () {
                        currentPage == 2
                            ? GoRouter.of(
                                context,
                              ).pushReplacement(AppRouters.createUserPage)
                            : controller.nextPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.linear,
                              );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
