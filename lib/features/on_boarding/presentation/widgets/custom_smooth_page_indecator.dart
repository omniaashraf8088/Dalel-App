import 'package:dalel_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomSmoothPageIndecator extends StatelessWidget {
  final PageController controller;
  final int count;

  const CustomSmoothPageIndecator({
    super.key,
    required this.controller,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: controller,
      count: count,
      effect: ExpandingDotsEffect(
        dotHeight:8,
        dotWidth:8,
        expansionFactor: 4, 
        activeDotColor: AppColors.deepBrown,
        dotColor: Colors.grey,
      ),
    );
  }
}
