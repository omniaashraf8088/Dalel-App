import 'package:dalel_app/features/auth/presentation/screens/sign_up_screens.dart';
import 'package:dalel_app/features/auth/presentation/screens/sign_in_screens.dart';
import 'package:dalel_app/features/on_boarding/presentation/screens/on_boarding._screen.dart';
import 'package:dalel_app/features/splash/presentation/screen/splash_screen.dart';
import 'package:flutter/material.dart';

class DalelApp extends StatelessWidget {
  const DalelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dalel App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/onBoarding': (context) => OnBoardingScreen(),
        '/signUp': (context) => SignUpScreens(),
        '/signIn': (context) => SignInScreens(),
      },
    );
  }
}
