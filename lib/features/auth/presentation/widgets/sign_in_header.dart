import 'package:dalel_app/core/utils/app_assets.dart';
import 'package:dalel_app/core/utils/app_colors.dart';
import 'package:dalel_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SignInHeader extends StatelessWidget {
  const SignInHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 375,
          height: 290,
          decoration: BoxDecoration(color: AppColors.primaryColor),
          child: Center(
            child: Text('Dale', style: AppTextStyles.saira700style32),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
             SvgPicture.asset(Assets.assetsImagesVector1,
                
              ),
              Spacer(),
              SvgPicture.asset(Assets.assetsImagesVector2),
            ],
          ),
        ),
      ],
    );
  }
}
