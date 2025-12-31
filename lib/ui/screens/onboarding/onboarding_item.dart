import 'package:flutter/material.dart';

import '../../utils/app_assets.dart';
import '../../utils/app_styles.dart';

class onboardingItem extends StatelessWidget {
  const onboardingItem({
    super.key,required this.image, required this.title,required this.subtitle
  });
  final String image, title, subtitle;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20,),
        Image.asset(AppAssets.islamiLogo),
        SizedBox(height: 90,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35),
          child: Image.asset(image,width: 372,height: 338,),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Text(title,style: AppStyles.goldBold24,),
        ),
        Text(subtitle,style: AppStyles.goldBold20,textAlign:TextAlign.center,),


      ],
    );
  }
}