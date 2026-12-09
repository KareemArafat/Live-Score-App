import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/generated/app_styles.dart';

class StatsGoalsDetailsBar extends StatelessWidget {
  const StatsGoalsDetailsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.h(12)),
      child: Row(
        children: [
          SizedBox(
            width: context.w(16),
            child: Text(t.rank, style: context.regular12GrayColor),
          ),
          SizedBox(width: context.w(6)),
          SizedBox(width: context.w(50)),
          Text(t.name, style: context.regular12GrayColor),
          const Spacer(),
          SizedBox(
            width: context.w(50),
            child: Center(
              child: Text(t.goal, style: context.regular12GrayColor),
            ),
          ),
          SizedBox(width: context.w(6)),
          SizedBox(
            width: context.w(50),
            child: Center(
              child: Text(t.penalty, style: context.regular12GrayColor),
            ),
          ),
        ],
      ),
    );
  }
}
