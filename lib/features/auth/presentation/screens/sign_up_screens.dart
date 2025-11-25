import 'package:dalel_app/core/router/routes_app.dart';
import 'package:dalel_app/core/utils/app_text_styles.dart';

import 'package:dalel_app/features/auth/presentation/widgets/check_have_account.dart';
import 'package:dalel_app/features/auth/presentation/widgets/sign_up_form.dart';

import 'package:flutter/material.dart';

class SignUpScreens extends StatelessWidget {
  const SignUpScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 130),
              Text('Welcome !', style: AppTextStyles.poppins600style28),
              SizedBox(height: 48),
              SignUpForm(),

              SizedBox(height: 16),
              CheckHaveAccount(
                askText: 'Already have an account? ',
                textSign: 'Sign In',
                onTap: () {
                  Navigator.of(context).pushNamed(Routes.signIn);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
