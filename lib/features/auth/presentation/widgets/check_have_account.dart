import 'package:dalel_app/core/utils/app_colors.dart';
import 'package:dalel_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class CheckHaveAccount extends StatelessWidget {
  const CheckHaveAccount({
    super.key,
    required this.textSign,
    required this.onTap,
    required this.askText
  });
  final String askText;
  final String textSign;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: askText,
        style: AppTextStyles.poppins400style12,
        children: [
          WidgetSpan(
            child: GestureDetector(
              onTap: onTap,
              child: Text(
                textSign,
                style: AppTextStyles.poppins400style12.copyWith(
                  color: AppColors.grey,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
