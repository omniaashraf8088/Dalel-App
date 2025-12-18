import 'package:dalel_app/core/api/chache_helper.dart';
import 'package:dalel_app/core/api/end_pionts.dart';
import 'package:dalel_app/core/widgets/custom_elevated_button.dart';
import 'package:dalel_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:dalel_app/features/auth/presentation/widgets/customFormField.dart';
import 'package:dalel_app/features/auth/presentation/widgets/forget_password_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_auth_ui/supabase_auth_ui.dart' hide AuthState;

class SignInForm extends StatelessWidget {
  const SignInForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit,AuthState>(
      listener: (context, state) {
        if (state is SignInSuccessState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Sign In Successful')));
          context.read<AuthCubit>().getUserProfile(
            CacheHelper().getDataString(key: ApiKey.id)!,
          );
          Navigator.pushNamed(context, '/profilePic');
        } else if (state is SignInFailureState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }
      },
      builder: (context, state) {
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
                  context.read<AuthCubit>().signIn();

                  Navigator.of(context).pushNamed('/home');
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
