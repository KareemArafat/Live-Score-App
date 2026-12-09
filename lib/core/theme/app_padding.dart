import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';

abstract class AppPadding {
  // Static paddings
  static const EdgeInsets tabItem = EdgeInsets.symmetric(
    horizontal: 12,
    vertical: 6,
  );
  static const EdgeInsets cardSmall = const EdgeInsets.all(12);
  static const EdgeInsets listHorizontal = const EdgeInsets.symmetric(horizontal: 12);

  // Responsive paddings
  static EdgeInsets pageHorizontal(BuildContext context) =>
      EdgeInsets.symmetric(horizontal: context.w(12));

  static EdgeInsets errorHorizontal(BuildContext context) =>
      EdgeInsets.symmetric(horizontal: context.w(24));

  static EdgeInsets tabBarVertical(BuildContext context) =>
      EdgeInsets.symmetric(vertical: context.h(12));

  static EdgeInsets listBottom(BuildContext context) =>
      EdgeInsets.only(bottom: context.h(30));

  static EdgeInsets card(BuildContext context) => EdgeInsets.symmetric(
    horizontal: context.w(12),
    vertical: context.h(12),
  );
}
