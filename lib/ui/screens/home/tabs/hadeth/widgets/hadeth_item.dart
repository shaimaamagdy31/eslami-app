import 'package:eslami_app/cores/utils/colors_manager.dart';
import 'package:eslami_app/model/hadeth_model.dart';
import 'package:eslami_app/ui/screens/hadeth_details/hadeth_details_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../../cores/utils/assets_manager.dart';

class HadethItem extends StatefulWidget {
  bool isSelected;
  int hadethIndex;
  HadethModel? hadethData;
  HadethItem({required this.isSelected,required this.hadethIndex});

  @override
  State<HadethItem> createState() => _HadethItemState();
}

class _HadethItemState extends State<HadethItem> {
  HadethModel? hadethData;
  @override
  void initState() {
    super.initState();
    readHadeethFile();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        Navigator.of(context).pushNamed(HadethDetailsScreen.routeName,arguments:hadethData );
      },
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: 8,
          vertical: widget.isSelected?8:20,
        ),
        //width: double.infinity,
        decoration: BoxDecoration(
            color: ColorManager.gold,
            borderRadius: BorderRadius.circular(20)
        ),
        child: Column(
            children: [
              Expanded(
                child:hadethData==null
                 ?Center(
                   child: CircularProgressIndicator(
                    color: ColorManager.black,
                    ),
                 )
                 :Padding(
                  padding: EdgeInsetsGeometry.only(top: 8,left: 8,right: 8),
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                             Image.asset(AssetsManager.leftCornerImageHadeth,fit: BoxFit.cover,),
                             Image.asset(AssetsManager.rightCornerImageHadeth,fit: BoxFit.cover),
                          ],
                        ),
                          Text(
                            hadethData!.title,
                            style: TextStyle(
                              fontSize: 24,
                              color: ColorManager.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ]
                      ),
                      Expanded(
                        child: Stack(
                            alignment: Alignment.topCenter,
                            children:[
                              Image.asset(AssetsManager.hadethCardBackground),
                              Text(hadethData!.content, style: TextStyle(
                                  fontSize: 16,
                                  color: ColorManager.black,
                                  fontWeight: FontWeight.w700,
                                  height:1.5
                              ),textAlign:TextAlign.center,textDirection:TextDirection.rtl,),
                            ]
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Image.asset(AssetsManager.mosqueImage,
                width: double.infinity,fit: BoxFit.fill,)
            ]
        ),
      ),
    );
  }
  readHadeethFile() async{
    String hadeth= await rootBundle.loadString("assets/Hadeeth/h${widget.hadethIndex+1}.txt");
    List<String> hadethLines =hadeth.split('\n');
    String hadethTitle=hadethLines[0];
    hadethLines.removeAt(0);
    String hadethContent=hadethLines.join(" ");
    hadethData=HadethModel(title: hadethTitle, content: hadethContent,number:widget.hadethIndex+1 );
    setState(() {

    });
  }
}
