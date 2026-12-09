import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/theme/app_images.dart';

class PlayerImage extends StatelessWidget {
  const PlayerImage({super.key, required this.image, required this.size});
  final String image;
  final double size;

  @override
  Widget build(BuildContext context) {
    final int decodeWidth = (size * MediaQuery.of(context).devicePixelRatio)
        .ceil();
    return Container(
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
      clipBehavior: Clip.antiAlias,
      child: Transform.translate(
        offset: Offset(0, size * 0.1),
        child: CachedNetworkImage(
          imageUrl: image,
          memCacheWidth: decodeWidth,
          progressIndicatorBuilder: (context, url, progress) =>
              Image.asset(AppImages.defaultPlayer),
          errorWidget: (context, url, error) =>
              Image.asset(AppImages.defaultPlayer),
        ),
      ),
    );
  }
}
