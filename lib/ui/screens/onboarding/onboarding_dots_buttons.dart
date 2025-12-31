import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_styles.dart';
import '../main/main.dart';

class onboarding_dots_buttons extends StatelessWidget {
  const onboarding_dots_buttons({
    super.key,
    required PageController pageController,
    required this.index,
  }) : _pageController = pageController;

  final PageController _pageController;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if(index!=0)...[
            ElevatedButton(
                style:ElevatedButton.styleFrom(
                    foregroundColor: Colors.transparent,
                    backgroundColor: Colors.transparent,
                    elevation: 0
                ) ,
                onPressed: (){
                  _pageController.previousPage(duration: Duration(microseconds: 300), curve: Curves.easeInOut);

                }, child: Text("Back",style: AppStyles.goldBold16,)
    ),]
                     else...[
                         SizedBox(width:60),],
            SmoothPageIndicator(
              controller: _pageController,
              count: 5,
              effect: ExpandingDotsEffect(activeDotColor: AppColors.gold,dotHeight: 6,dotColor: AppColors.grey,dotWidth: 7),
            ),

            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.transparent,
                    backgroundColor: Colors.transparent,
                    elevation: 0
                ),
                onPressed: (){
                  if(index<4){
                    _pageController.nextPage(duration: Duration(microseconds: 300), curve: Curves.easeInOut);
                  }
                  else{
                    Navigator.pushNamed(context, Main.routeName);
                  }


                }, child: Text(index==4?"Finish":"Next",style: AppStyles.goldBold16,))
          ],),
      ),
    );
  }
}