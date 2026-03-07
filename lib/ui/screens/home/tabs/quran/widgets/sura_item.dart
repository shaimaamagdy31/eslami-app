import 'package:eslami_app/cores/utils/assets_manager.dart';
import 'package:eslami_app/cores/utils/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../sura_details/sura_details_screen.dart';

class SuraListItem extends StatelessWidget {
 // i can do SuraModel object only

  int suraNumber;
  String suraNameArabic;
  String suraNameEnglish;
  int verses;

  SuraListItem({
    required this.suraNumber,
    required this.suraNameArabic,
    required this.suraNameEnglish,
    required this.verses,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.of(context).pushNamed(SuraDetailsScreen.routeName,arguments: suraNumber);

      },
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
              children:
                [SvgPicture.asset(AssetsManager.suraNumberFrame),
                 Text(suraNumber.toString(),style: TextStyle(
                      color: ColorManager.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700
                  ),),

                ]),
          SizedBox(width: 24,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(suraNameEnglish,style: TextStyle(
                color: ColorManager.white,
                fontSize: 20,
                fontWeight: FontWeight.w700
              ),),
              Text("${verses} Verses",style: TextStyle(
                  color: ColorManager.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700
              ),),
            ],
          ),
          Spacer(),
          Text(suraNameArabic,style: TextStyle(
              color: ColorManager.white,
              fontSize: 20,
              fontWeight: FontWeight.w700
          ),),



        ],
      ),
    );


  }
}
