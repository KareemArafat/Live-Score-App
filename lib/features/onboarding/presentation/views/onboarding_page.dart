import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_images.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:live_score_app/features/onboarding/presentation/widgets/onboarding_indicator.dart';
import 'package:live_score_app/features/onboarding/presentation/widgets/onboarding_text.dart';
import 'package:live_score_app/core/widgets/custom_animated_button.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int currentPage = 0;
  bool isOut = false;
  PageController controller = PageController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void goToCreateUser() {
    GoRouter.of(context).pushReplacement(AppRouters.createUserPage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller,
            onPageChanged: (value) {
              setState(() => isOut = true);
              Timer(
                Duration(milliseconds: 300),
                () => setState(() {
                  currentPage = value;
                  isOut = false;
                }),
              );
            },
            children: [
              OnboardingView(image: AppImages.onBoarding1),
              OnboardingView(image: AppImages.onBoarding2),
              OnboardingView(image: AppImages.onBoarding3),
            ],
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: context.h(20),
                horizontal: context.w(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OnboardingText(index: currentPage, isOut: isOut),
                  SizedBox(height: context.h(20)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      OnboardingIndicator(isActive: currentPage == 0),
                      OnboardingIndicator(isActive: currentPage == 1),
                      OnboardingIndicator(isActive: currentPage == 2),
                    ],
                  ),
                  SizedBox(height: context.h(30)),
                  currentPage == 2
                      ? CustomAnimatedButton(
                          widget: Text(
                            'Get Started',
                            style: AppStyles.body14(
                              context,
                            ).copyWith(height: 1),
                          ),
                          onTap: () => goToCreateUser(),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomAnimatedButton(
                              widget: Text(
                                'Skip',
                                style: AppStyles.body14(
                                  context,
                                ).copyWith(height: 1),
                              ),
                              onTap: () => goToCreateUser(),
                            ),
                            CustomAnimatedButton(
                              widget: Icon(
                                Icons.navigate_next_outlined,
                                size: context.sp(14),
                              ),
                              onTap: () => controller.nextPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.linear,
                              ),
                            ),
                          ],
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
