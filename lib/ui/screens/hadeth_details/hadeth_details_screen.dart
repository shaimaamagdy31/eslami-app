import 'package:eslami_app/model/hadeth_model.dart';
import 'package:flutter/material.dart';

import '../../../cores/utils/assets_manager.dart';
import '../../../cores/utils/colors_manager.dart';

class HadethDetailsScreen extends StatelessWidget {
  static const String routeName="hadeth-details";

  @override
  Widget build(BuildContext context) {
    HadethModel hadethModel=ModalRoute.of(context)!.settings.arguments as HadethModel;
    return Scaffold(
      backgroundColor: ColorManager.black,
      appBar:AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        iconTheme: IconThemeData(color: ColorManager.gold),
        title: Text(
         "Hadeth ${hadethModel.number}",
          style: TextStyle(
            fontSize: 20,
            color: ColorManager.gold,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body:Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(AssetsManager.leftCornerImage),
                          Image.asset(AssetsManager.rightCornerImage),
                        ],
                      ),
                      Text(
                        hadethModel.title,
                        style: TextStyle(
                          fontSize: 24,
                          color: ColorManager.gold,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Expanded(
                  child:SingleChildScrollView(
                     child: Text(
                       hadethModel.content, style: TextStyle(
                       fontSize: 20,
                       color: ColorManager.gold,
                       fontWeight: FontWeight.w700,
                       height: 2.5
                       ),
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                     ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Row(children:[Expanded(child: Image.asset(AssetsManager.bottomImage))])
        ],
      )
    );
  }
}
