import 'package:dalel_app/core/utils/app_text_styles.dart';
import 'package:dalel_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:dalel_app/features/auth/presentation/widgets/check_have_account.dart';
import 'package:dalel_app/features/auth/presentation/widgets/sign_in_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInBody extends StatelessWidget {
  const SignInBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
           Text('Welcome Back !', style: AppTextStyles.poppins500style24),
          SizedBox(height:46),
          SignInForm(),
          SizedBox(height: 16),
          CheckHaveAccount(
            askText: 'Don’t have an account ?',
            textSign: 'Sign In',
            onTap: () {
              
              
              Navigator.of(context).pushNamed('/signUp');
            },
          ),
        ],
      ),
    );
  }
}