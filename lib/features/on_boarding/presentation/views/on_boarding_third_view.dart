import 'package:flutter/material.dart';

class OnBoardingThirdView extends StatelessWidget {
  const OnBoardingThirdView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/on_boarding/on_boarding3.jpg'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
