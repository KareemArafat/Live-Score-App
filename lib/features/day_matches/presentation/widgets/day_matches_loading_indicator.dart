import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';

class DayMatchesLoadingIndicator extends StatelessWidget {
  const DayMatchesLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 8,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.all(context.rMin(2)),
        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
        child: CustomLoadingWidget(
          withSecColor: true,
          size: context.rMin(-5),
          width: context.rMin(3),
        ),
      ),
    );
  }
}
