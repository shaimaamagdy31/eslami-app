import 'package:eslami_app/cores/utils/assets_manager.dart';
import 'package:eslami_app/cores/utils/colors_manager.dart';
import 'package:eslami_app/cores/utils/strings_manager.dart';
import 'package:eslami_app/ui/screens/home/tabs/hadeth/hadeth_tab.dart';
import 'package:eslami_app/ui/screens/home/tabs/quran/quran_tab.dart';
import 'package:eslami_app/ui/screens/home/tabs/sebha/sebha_tab.dart';
import 'package:eslami_app/ui/screens/home/tabs/time/time_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../tabs/radio/radio_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName="home";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex=0;
  List<Widget> tabs=[
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: ColorManager.black,
    bottomNavigationBar: NavigationBar(
        selectedIndex:selectedIndex ,
        // return selected Index
        onDestinationSelected: (value){
          setState(() {
            selectedIndex=value;
          });

        },
        backgroundColor: ColorManager.gold,
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        indicatorColor: ColorManager.black.withValues(alpha: 0.6),
        labelTextStyle: WidgetStateTextStyle.resolveWith(
            (states){
              return TextStyle(
                color: ColorManager.white,
                fontWeight: FontWeight.w700,
                fontSize: 12
              );
            },
        ),
        destinations: [
         NavigationDestination(
             selectedIcon:SvgPicture.asset(AssetsManager.quran_selected),
             icon: SvgPicture.asset(AssetsManager.quran),
             label:StringsManager.homeTap ),
         NavigationDestination(
              selectedIcon:SvgPicture.asset(AssetsManager.hadeth_selected),
              icon: SvgPicture.asset(AssetsManager.hadeth),
              label:StringsManager.hadethTap ),
         NavigationDestination(
              selectedIcon:SvgPicture.asset(AssetsManager.sebha_selected),
              icon: SvgPicture.asset(AssetsManager.sebha),
              label:StringsManager.sebhaTap ),
         NavigationDestination(
              selectedIcon:SvgPicture.asset(AssetsManager.radio_selected),
              icon: SvgPicture.asset(AssetsManager.radio),
              label:StringsManager.radioTap ),
         NavigationDestination(
              selectedIcon:SvgPicture.asset(AssetsManager.time_selected),
              icon: SvgPicture.asset(AssetsManager.time),
              label:StringsManager.timeTap ),

    ]),
    body:tabs[selectedIndex] ,



    );
  }
}
