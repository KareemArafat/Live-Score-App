import 'package:flutter/material.dart';

class OnBoardingFirstView extends StatelessWidget {
  const OnBoardingFirstView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/on_boarding/on_boarding1.jpg'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
