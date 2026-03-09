import 'package:eslami_app/cores/utils/strings_manager.dart';
import 'package:eslami_app/model/sura_model.dart';
import 'package:eslami_app/ui/screens/home/tabs/quran/widgets/most_recently_item.dart';
import 'package:eslami_app/ui/screens/home/tabs/quran/widgets/sura_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../cores/utils/assets_manager.dart';
import '../../../../../cores/utils/colors_manager.dart';

class QuranTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetsManager.quran_background),
          fit: BoxFit.fill,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: AlignmentGeometry.center,
                child: Image.asset(
                  AssetsManager.eslami_header,
                  width: screenWidth * 0.75,
                ),
              ),
              SizedBox(height: 21),
              TextField(
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.white,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: ColorManager.black.withValues(alpha: 0.7),
                  hintText: StringsManager.suraName,
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ColorManager.white,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: ColorManager.gold),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: ColorManager.gold),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: ColorManager.gold),
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsetsGeometry.only(
                      top: 14,
                      bottom: 13,
                      left: 15,
                      right: 11,
                    ),
                    child: SvgPicture.asset(AssetsManager.quran_icon),
                  ),
                ),
              ),
              SizedBox(height: 21),
              Text(
                StringsManager.mostRecently,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.white,
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: screenHeight * 0.15,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => MostRecentlyItem(),
                  separatorBuilder: (context, index) => SizedBox(width: 10),
                  itemCount: 10,
                ),
              ),
              SizedBox(height: 10),
              Text(
                StringsManager.suraList,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.white,
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) => SuraListItem(
                    suraNumber: SuraModel.suraList[index].suraNumber,
                    suraNameArabic:SuraModel.suraList[index].suraNameArabic ,
                    suraNameEnglish:SuraModel.suraList[index].suraNameEnglish ,
                    verses:SuraModel.suraList[index].verses ,

                  ),
                  separatorBuilder: (context, index) => Divider(
                    endIndent: 40,
                    indent: 40,
                  ),
                  itemCount: SuraModel.suraList.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
