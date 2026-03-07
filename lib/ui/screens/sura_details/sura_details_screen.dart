import 'package:eslami_app/cores/utils/assets_manager.dart';
import 'package:eslami_app/cores/utils/colors_manager.dart';
import 'package:eslami_app/model/sura_model.dart';
import 'package:flutter/material.dart';

class SuraDetailsScreen extends StatelessWidget {
  static const String routeName = "sura_details";

  @override
  Widget build(BuildContext context) {
    int suraNumber = ModalRoute.of(context)!.settings.arguments as int;
    int suraIndex = 0;
    if (suraNumber != 1) {
      suraIndex = suraNumber - 1;
    }

    return Scaffold(
      backgroundColor: ColorManager.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        iconTheme: IconThemeData(color: ColorManager.gold),
        title: Text(
          SuraModel.suraList[suraIndex].suraNameEnglish,
          style: TextStyle(
            fontSize: 20,
            color: ColorManager.gold,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(AssetsManager.leftCornerImage),
                    Text(
                      SuraModel.suraList[suraIndex].suraNameArabic,
                      style: TextStyle(
                        fontSize: 24,
                        color: ColorManager.gold,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Image.asset(AssetsManager.rightCornerImage),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        "[1] بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ [2] الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ [3] الرَّحْمَنِ الرَّحِيمِ [4] مَالِكِ يَوْمِ الدِّينِ [5] إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ [6] اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ [7] صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّين",
                        style: TextStyle(
                            fontSize: 20,
                            color: ColorManager.gold,
                            fontWeight: FontWeight.w700,
                            height: 2.5
                        ),
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,

                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
           Spacer(),
           Row(children:[Expanded(child: Image.asset(AssetsManager.bottomImage))])
        ],
      ),
    );
  }
}
