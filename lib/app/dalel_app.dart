import 'package:dalel_app/features/auth/presentation/screens/sign_up_screens.dart';
import 'package:dalel_app/features/auth/presentation/screens/sign_in_screens.dart';
import 'package:dalel_app/features/on_boarding/presentation/screens/on_boarding._screen.dart';
import 'package:dalel_app/features/splash/presentation/screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dalel_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:dalel_app/core/api/dio_consumer.dart';
import 'package:dio/dio.dart';
import 'package:dalel_app/features/home/presentation/screens/home_screen.dart';

class DalelApp extends StatelessWidget {
  const DalelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(DioConsumer(dio: Dio())),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Dalel App',
        theme: ThemeData(primarySwatch: Colors.blue),
        initialRoute: '/',
        routes: {
          '/': (context) => SplashScreen(),
          '/onBoarding': (context) => OnBoardingScreen(),
          '/signUp': (context) => SignUpScreens(),
          '/signIn': (context) => SignInScreens(),
          '/home': (context) => const HomeScreen(),
        },
      ),
    );
  }
}
