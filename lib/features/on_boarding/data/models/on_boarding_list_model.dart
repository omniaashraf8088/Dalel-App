import 'package:dalel_app/core/utils/app_assets.dart';

class OnBoardingListModel {
  final String image;
  final String title;
  final String subTitle;
  OnBoardingListModel({
    required this.image,
    required this.title,
    required this.subTitle,
  });
}

final List<OnBoardingListModel> onBoardingList = [
  OnBoardingListModel(
    image: Assets.assetsImagesOnBoarding1,
    title: "Explore The history with\nDalel in a smart way",
    subTitle:
        'Using our app’s history libraries\n you can find many historical periods',
  ),
  OnBoardingListModel(
    image: Assets.assetsImagesOnBoarding2,
    title: "From every place\n on earth",
    subTitle: 'A big variety of ancient places\n from all over the world',
  ),
  OnBoardingListModel(
    image: Assets.assetsImagesOnboarding3, // Use the third image asset here
    title: "Using modern AI technology\nfor better user experience",
    subTitle:
        'AI provide recommendations and helps\n you to continue the search journey',
  ),
];
