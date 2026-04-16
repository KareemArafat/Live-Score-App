import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:live_score_app/core/responsive_helpers/size_provider.dart';

extension SizeHelperExtensions on BuildContext {
  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;

  double get screenHight => isLandscape
      ? MediaQuery.of(this).size.width
      : MediaQuery.of(this).size.height;

  double get screenWidth => isLandscape
      ? MediaQuery.of(this).size.height
      : MediaQuery.of(this).size.width;

  SizeProvider get sizeProvider => SizeProvider.of(this);
  double get scaleHeight => sizeProvider.height / sizeProvider.baseSize.height;
  double get scaleWidth => sizeProvider.width / sizeProvider.baseSize.width;

  double h(num height) => height * scaleHeight;

  double w(num width) => width * scaleWidth;

  double sp(num fontSize) => fontSize * scaleWidth;

  double r(num size) => size * min(scaleHeight, scaleWidth);
}
