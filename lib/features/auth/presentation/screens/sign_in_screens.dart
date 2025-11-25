
import 'package:dalel_app/features/auth/presentation/widgets/sign_in_body.dart';
import 'package:dalel_app/features/auth/presentation/widgets/sign_in_header.dart';
import 'package:flutter/material.dart';

class SignInScreens extends StatelessWidget {
  const SignInScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SignInHeader(),
            SizedBox(height: 32),
           SignInBody()
          ],
        ),
      ),
    );
  }
}
