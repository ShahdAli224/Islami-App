import 'package:flutter/material.dart';
import 'package:islami_c17/ui/utils/app_assets.dart';
import 'package:islami_c17/ui/utils/app_styles.dart';

class Sebha extends StatefulWidget {
  const Sebha({super.key});

  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> {
  List<String> azkar = ["سبحان الله", "الحمد الله", "الله اكبر"];
  int counter = 0;
  int zekrIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.bgSebha, fit: BoxFit.cover),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Image.asset(AppAssets.islamiLogo),
              ),
              Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى", style: AppStyles.goldBold36),
              Transform.translate(
                offset: Offset(0, 3),
                child: Image.asset(AppAssets.headSebha, width: 145, height: 86),
              ),
              InkWell(
                onTap: () {
                  setState(() {
                    if (counter == 33) {
                      counter = 0;
                      zekrIndex++;
                      if (zekrIndex == azkar.length) {
                        zekrIndex = 0;
                      }
                    } else {
                      counter++;
                    }
                  });
                  print("Counter =$counter");
                },
                child: Stack(
                  children: [
                    Center(
                      child: Image.asset(
                        AppAssets.bodySebha,
                        width: 379,
                        height: 381,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 150),
                      child: Center(
                        child: Text(
                          azkar[zekrIndex],
                          style: AppStyles.goldBold36,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 220),
                      child: Center(
                        child: Text(
                          counter.toString(),
                          style: AppStyles.goldBold36,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
