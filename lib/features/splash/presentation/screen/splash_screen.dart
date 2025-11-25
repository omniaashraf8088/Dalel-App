
import 'package:dalel_app/core/utils/app_colors.dart';
import 'package:dalel_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initializationSplashScreenMethod();
    });
  }

  void initializationSplashScreenMethod() async {
    await Future.delayed(const Duration(seconds: 5));
    if (!mounted) return;
    FlutterNativeSplash.remove();
    Navigator.of(context).pushReplacementNamed('/onBoarding');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: Center(
        child: Text('Dalel', style: AppTextStyles.pacifico400style64),
      ),
    );
  }
}
