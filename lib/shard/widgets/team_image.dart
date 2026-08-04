import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/theme/app_images.dart';

class TeamImage extends StatelessWidget {
  const TeamImage({
    super.key,
    required this.image,
    required this.size,
    this.onLeft = false,
  });
  final String image;
  final double size;
  final bool onLeft;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      height: size,
      width: size,
      imageUrl: image,
      fit: BoxFit.contain,
      alignment: onLeft ? Alignment.centerLeft : Alignment.center,
      progressIndicatorBuilder: (_, _, _) => Image.asset(AppImages.defaultTeam),
      errorWidget: (_, _, _) => Image.asset(AppImages.defaultTeam),
    );
  }
}
