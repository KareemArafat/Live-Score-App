import 'package:flutter/material.dart';
import 'package:live_score_app/core/theme/app_padding.dart';
import 'package:live_score_app/generated/app_styles.dart';

class CustomTabBarView extends StatelessWidget {
  const CustomTabBarView({super.key, required this.tabs, required this.views});

  final List<String> tabs;
  final List<Widget> views;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Column(
        children: [
          TabBar(
            dividerColor: Colors.transparent,
            overlayColor: WidgetStateProperty.all(Colors.transparent),
            unselectedLabelStyle: context.regular14White,
            labelStyle: context.regular14White,
            tabAlignment: TabAlignment.center,
            padding: AppPadding.tabBarVertical(context),
            isScrollable: true,
            indicator: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.white),
            ),
            tabs: tabs
                .map(
                  (label) =>
                      Padding(padding: AppPadding.tabItem, child: Text(label)),
                )
                .toList(),
          ),
          Expanded(child: TabBarView(children: views)),
        ],
      ),
    );
  }
}
