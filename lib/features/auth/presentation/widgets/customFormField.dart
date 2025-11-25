import 'package:dalel_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomFormfield extends StatelessWidget {
  const CustomFormfield({
    super.key,
    required this.labelText,
    this.controller,
    this.obscureText = false,
  });
  final String labelText;
  final bool obscureText;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      autofocus: true,
      clipBehavior: Clip.hardEdge,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: AppTextStyles.poppins400style12.copyWith(
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}
