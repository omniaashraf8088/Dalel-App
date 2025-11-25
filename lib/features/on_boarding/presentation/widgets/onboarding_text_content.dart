import 'package:dalel_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class OnBoardingTextContent extends StatelessWidget {
  final String title;
  final String subTitle;
  const OnBoardingTextContent({
    super.key,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: AppTextStyles.poppins500style24,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Text(
          subTitle,
          style: AppTextStyles.poppins300style16,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
