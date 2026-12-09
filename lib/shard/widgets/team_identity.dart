import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

class TeamIdentity extends StatelessWidget {
  const TeamIdentity({
    super.key,
    required this.name,
    this.image,
    this.leading,
    this.onTap,
    this.markSize = 16,
    this.horizontalPadding = 10,
    this.verticalPadding = 5,
    this.markGap = 8,
    this.textStyle,
  });
  final String name;
  final String? image;
  final Widget? leading;
  final void Function()? onTap;
  final double markSize;
  final double horizontalPadding;
  final double verticalPadding;
  final double markGap;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final String markImage = image ?? '';
    final Widget? mark =
        leading ??
        (markImage.isEmpty
            ? null
            : TeamImage(image: markImage, size: context.rMin(markSize)));
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(horizontalPadding),
          vertical: context.h(verticalPadding),
        ),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (mark != null) ...[
              mark,
              SizedBox(width: context.w(markGap)),
            ],
            Flexible(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textStyle ?? AppStyles.body12(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
