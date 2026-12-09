import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';

class LineupPlayerScore extends StatelessWidget {
  const LineupPlayerScore({
    super.key,
    required this.image,
    required this.num,
    required this.isLeft,
    this.size,
  });
  final String image;
  final int num;
  final bool isLeft;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final imageSize = size ?? context.rMin(15);
    final overlap = imageSize * 0.4;
    return SizedBox(
      width: imageSize + ((num - 1) * overlap),
      height: imageSize,
      child: Stack(
        children: List.generate(
          num,
          (index) => Positioned(
            left: isLeft ? (num - 1 - index) * overlap : null,
            right: isLeft ? null : (num - 1 - index) * overlap,
            child: Container(
              padding: EdgeInsets.all(imageSize * 2 / 15),
              height: imageSize,
              width: imageSize,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Image.asset(image),
            ),
          ),
        ),
      ),
    );
  }
}
