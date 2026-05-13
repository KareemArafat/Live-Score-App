import 'package:flutter/material.dart';

class OnBoardingSecondView extends StatelessWidget {
  const OnBoardingSecondView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/on_boarding/on_boarding2.jpg'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
