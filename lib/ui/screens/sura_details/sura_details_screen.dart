import 'package:eslami_app/cores/utils/assets_manager.dart';
import 'package:eslami_app/cores/utils/colors_manager.dart';
import 'package:eslami_app/model/sura_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SuraDetailsScreen extends StatefulWidget {
  static const String routeName = "sura_details";

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  String suraText="";
  @override
  Widget build(BuildContext context){

    int suraNumber = ModalRoute.of(context)!.settings.arguments as int;
    int suraIndex = 0;
    if (suraNumber != 1) {
      suraIndex = suraNumber - 1;
    }

    if(suraText.isEmpty) {
      // will in back ground an if is finishing will give me result
      readFile(suraNumber); //non blocking code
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
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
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
                    Expanded(
                      child:(suraText.isEmpty)?Center(child: CircularProgressIndicator(
                        color: ColorManager.gold,
                      )):
                      SingleChildScrollView(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                suraText,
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
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Row(children:[Expanded(child: Image.asset(AssetsManager.bottomImage))])
          ],
        ),
      ),
    );
  }

  // future fun because async
  readFile(int suraNumber) async{
    // future String
    String suraTextFile=await rootBundle.loadString("assets/Suras/${suraNumber}.txt");
    List<String> suraLines=suraTextFile.split("\n");
    for(int i=0;i<suraLines.length;i++){
      suraText+=suraLines[i];
      suraText+="(${i+1})";
    }
    setState(() {
      
    });

  }
}

