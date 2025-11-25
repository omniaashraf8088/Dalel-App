import 'package:dalel_app/core/widgets/custom_elevated_button.dart';
import 'package:dalel_app/features/auth/presentation/widgets/customFormField.dart';
import 'package:dalel_app/features/auth/presentation/widgets/terms_and_condition.dart';
import 'package:flutter/material.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});
  //final GlobalKey <StateForm>formKey;

  @override
  Widget build(BuildContext context) {
    return Form(
      //key: ,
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

          CustomElevatedButton(
            buttomText: 'Sign Up',
            onPressed: () {
              Navigator.of(context).pushNamed('/signIn');
            },
          ),
        ],
      ),
    );
  }
}
