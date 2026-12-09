import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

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
    if (image.isEmpty) {
      return SizedBox(height: size, width: size);
    }
    final int decodeWidth = (size * MediaQuery.of(context).devicePixelRatio)
        .ceil();
    return CachedNetworkImage(
      height: size,
      width: size,
      imageUrl: image,
      memCacheWidth: decodeWidth,
      fit: BoxFit.contain,
      alignment: onLeft ? Alignment.centerLeft : Alignment.center,
      progressIndicatorBuilder: (_, _, _) =>
          SizedBox(height: size, width: size),
      errorWidget: (_, _, _) => SizedBox(height: size, width: size),
    );
  }
}
