import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_images.dart';

class CustomScaffold extends StatelessWidget {
  const CustomScaffold({
    super.key,
    required this.body,
    this.bottomNavigationBar,
    this.appBar,
    this.drawer,
    this.resizeToAvoidBottomInset = false,
  });
  final Widget body;
  final Widget? drawer;
  final Widget? bottomNavigationBar;
  final PreferredSizeWidget? appBar;
  final bool resizeToAvoidBottomInset;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.background),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        backgroundColor: Colors.transparent,
        bottomNavigationBar: bottomNavigationBar,
        appBar: appBar,
        drawer: drawer,
        body: SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsets.only(top: context.isLandscape ? 8 : 0),
            child: body,
          ),
        ),
      ),
    );
  }
}
