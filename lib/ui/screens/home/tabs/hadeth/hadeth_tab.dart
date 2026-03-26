import 'package:eslami_app/cores/utils/colors_manager.dart';
import 'package:eslami_app/ui/screens/home/tabs/hadeth/widgets/hadeth_item.dart';
import 'package:flutter/material.dart';

import '../../../../../cores/utils/assets_manager.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  final controller = PageController(viewportFraction: 0.8);
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetsManager.hadethBackground),
          fit: BoxFit.fill,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentGeometry.center,
              child: Image.asset(
                AssetsManager.eslami_header,
                width: screenWidth * 0.75,
              ),
            ),
            SizedBox(height: 35),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemBuilder: (context, index) =>
                    HadethItem(isSelected: index == currentPage,hadethIndex: index,),
                itemCount: 50,
                onPageChanged: (newPageIndex) {
                  setState(() {
                    currentPage = newPageIndex;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
