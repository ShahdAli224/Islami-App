import 'package:flutter/material.dart';
import 'package:islami_c17/ui/utils/app_colors.dart';
import 'package:islami_c17/ui/utils/app_styles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../utils/app_assets.dart';
import 'onboarding_dots_buttons.dart';
import 'onboarding_item.dart';

class Onboarding_Page extends StatefulWidget {
  static const routeName = "onboarding";
  const Onboarding_Page({super.key});

  @override
  State<Onboarding_Page> createState() => _Onboarding_PageState();
}

class _Onboarding_PageState extends State<Onboarding_Page> {
  @override
  final PageController _pageController=PageController();
  int currentIndex=0;
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBlack,
      body:Stack(
      children: [
        PageView(
          controller: _pageController,
          onPageChanged: (index){
            setState(() {
              currentIndex=index;
            });
          },
          children: [
            onboardingItem(image: AppAssets.welcomeImg,title: "Welcome To Islmi App",subtitle: "",),
            onboardingItem(image: AppAssets.welcomToIslamy,title: "Welcome To Islami",subtitle: "We Are Very Excited To Have You In Our Community",),
            onboardingItem(image: AppAssets.readingQuran,title: "Reading the Quran",subtitle: "Read, and your Lord is the Most Generous",),
            onboardingItem(image: AppAssets.bearish,title: "Bearish",subtitle: "Praise the name of your Lord, the Most High",),
            onboardingItem(image: AppAssets.radio,title: "Holy Quran Radio",subtitle: "You can listen to the Holy Quran Radio through the application for free and easily",),
          ],
        ),
        onboarding_dots_buttons(pageController: _pageController,index: currentIndex,)
      ],
    ) ,);
  }
}




