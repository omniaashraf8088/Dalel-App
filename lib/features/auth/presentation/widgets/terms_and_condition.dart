import 'package:dalel_app/core/utils/app_colors.dart';
import 'package:dalel_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class TermsAndCondition extends StatefulWidget {
  const TermsAndCondition({super.key});

  @override
  State<TermsAndCondition> createState() => _TermsAndConditionState();
}

class _TermsAndConditionState extends State<TermsAndCondition> {
  bool value = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: (val) {
            setState(() {
              value = val ?? false;
            });
          },
          activeColor: AppColors.deepBrown,
          checkColor: AppColors.offWhite,
          side: BorderSide(color: value ? AppColors.deepBrown : Colors.grey),
        ),
       
        Text.rich(
          TextSpan(
            text: 'I have agree to our ',
            style: AppTextStyles.poppins400style12.copyWith(
              color: AppColors.deepBrown,
            ),
            children: [
              TextSpan(
                text: 'Terms & Conditions',
                style: AppTextStyles.poppins400style12.copyWith(
                  color: AppColors.deepBrown,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
