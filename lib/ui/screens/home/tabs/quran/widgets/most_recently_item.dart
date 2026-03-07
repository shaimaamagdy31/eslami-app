import 'package:eslami_app/cores/utils/assets_manager.dart';
import 'package:eslami_app/cores/utils/colors_manager.dart';
import 'package:flutter/material.dart';

class MostRecentlyItem extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.all(7),
      decoration: BoxDecoration(
        color: ColorManager.gold,
        borderRadius: BorderRadius.circular(20)
      ),
      child: Row(
        children: [
          Column(
           mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text("Al-Anbiya",style: TextStyle(
                color: ColorManager.black,
                fontWeight: FontWeight.w700,
                fontSize: 24
              ),),
              Text("الأنبياء",style: TextStyle(
                  color: ColorManager.black,
                  fontWeight: FontWeight.w700,
                  fontSize: 24
              )),
              Text("112 Verses",style: TextStyle(
                  color: ColorManager.black,
                  fontWeight: FontWeight.w700,
                  fontSize: 14
              )),
            ],
          ),
          Image.asset(AssetsManager.most_recent)
        ],
      ),

    );
  }
}
