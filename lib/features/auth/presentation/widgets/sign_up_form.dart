import 'package:dalel_app/core/function/show_scaffold_snack_bar.dart';
import 'package:dalel_app/core/widgets/custom_elevated_button.dart';
import 'package:dalel_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:dalel_app/features/auth/presentation/widgets/customFormField.dart';
import 'package:dalel_app/features/auth/presentation/widgets/terms_and_condition.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpForm extends StatelessWidget {
  SignUpForm({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is SignUpSuccessState) {
          showScaffoldSnackBar(context, snackBarText: 'Sign Up Successful!');

          Navigator.of(context).pushNamed('/signIn');
        } else if (state is SignUpFailureState) {
          showScaffoldSnackBar(
            context,
            snackBarText: 'Sign Up Failed: ${state.errorMessage}',
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: context.read<AuthCubit>().signUpFormKey,
          child: Column(
            children: [
              CustomFormfield(labelText: 'Frist name'),
              SizedBox(height: 16),
              CustomFormfield(labelText: 'Last name'),
              SizedBox(height: 16),
              CustomFormfield(labelText: 'Email Adress'),
              SizedBox(height: 16),
              CustomFormfield(labelText: 'Password', obscureText: true),
              SizedBox(height: 16),
              TermsAndCondition(),
              SizedBox(height: 50),

              state is SignInLoadingState
                  ? CircularProgressIndicator()
                  : CustomElevatedButton(
                      buttomText: 'Sign Up',
                      onPressed: () {
                        context.read<AuthCubit>().signUp();
                        Navigator.of(context).pushNamed('/signIn');
                      },
                    ),
            ],
          ),
        );
      },
    );
  }
}
