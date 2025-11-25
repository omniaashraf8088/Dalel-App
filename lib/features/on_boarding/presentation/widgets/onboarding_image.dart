import 'package:flutter/material.dart';

class OnBoardingImage extends StatelessWidget {
  final String imagePath;
  const OnBoardingImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343,
      height: 200,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
    );
  }
}
