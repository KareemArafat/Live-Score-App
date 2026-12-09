import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/theme/app_colors.dart';

class CircularFlag extends StatelessWidget {
  const CircularFlag({super.key, required this.image, required this.size});
  final String image;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size,
      backgroundColor: AppColors.grayColor,
      backgroundImage: CachedNetworkImageProvider(image),
    );
  }
}
