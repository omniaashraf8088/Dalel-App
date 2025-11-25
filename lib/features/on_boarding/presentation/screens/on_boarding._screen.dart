import 'package:dalel_app/core/utils/app_colors.dart';
import 'package:dalel_app/core/utils/app_text_styles.dart';
import 'package:dalel_app/core/widgets/custom_elevated_button.dart';
import 'package:dalel_app/features/on_boarding/data/models/on_boarding_list_model.dart';
import 'package:dalel_app/features/on_boarding/presentation/widgets/custom_smooth_page_indecator.dart';
import 'package:dalel_app/features/on_boarding/presentation/widgets/onboarding_image.dart';
import 'package:dalel_app/features/on_boarding/presentation/widgets/onboarding_text_content.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: _currentIndex == onBoardingList.length - 1
            ? null
            : AppBar(
                automaticallyImplyLeading: false,
                title: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Skip',
                    style: AppTextStyles.poppins300style16.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                backgroundColor: AppColors.offWhite,
                elevation: 0,
              ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 500,
                child: PageView.builder(
                  controller: _pageController,
                  physics: const PageScrollPhysics(),
                  itemCount: onBoardingList.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final model = onBoardingList[index];
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 32),
                          OnBoardingImage(imagePath: model.image),
                          const SizedBox(height: 34),
                          CustomSmoothPageIndecator(
                            controller: _pageController,
                            count: onBoardingList.length,
                          ),
                          const SizedBox(height: 32),
                          OnBoardingTextContent(
                            title: model.title,
                            subTitle: model.subTitle,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 64),
              CustomElevatedButton(
                buttomText: _currentIndex == onBoardingList.length - 1
                    ? 'Create Account'
                    : 'Next',
                onPressed: () {
                  if (_currentIndex < onBoardingList.length - 1) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.bounceIn,
                    );
                  } else {
                    Navigator.of(context).pushReplacementNamed('/signUp');
                  }
                },
              ),
              if (_currentIndex == onBoardingList.length - 1) ...[
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushReplacementNamed('/signUp');
                  },
                  child: Text(
                    'Login Now',
                    style: AppTextStyles.poppins300style16.copyWith(
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                      color: AppColors.deepBrown,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
