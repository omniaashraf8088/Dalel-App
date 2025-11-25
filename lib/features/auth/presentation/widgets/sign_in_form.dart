import 'package:dalel_app/core/widgets/custom_elevated_button.dart';
import 'package:dalel_app/features/auth/presentation/widgets/customFormField.dart';
import 'package:dalel_app/features/auth/presentation/widgets/forget_password_widget.dart';
import 'package:flutter/material.dart';

class SignInForm extends StatelessWidget {
  const SignInForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          CustomFormfield(labelText: 'Email Address'),
          SizedBox(height: 29),
          CustomFormfield(labelText: 'Password', obscureText: true),
          SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: ForgetPasswordWidget(),
          ),
          SizedBox(height: 81),
          CustomElevatedButton(
            buttomText: 'Sign In',
            onPressed: () {
              Navigator.of(context).pushNamed('/home');
            },
          ),
        ],
      ),
    );
  }
}
