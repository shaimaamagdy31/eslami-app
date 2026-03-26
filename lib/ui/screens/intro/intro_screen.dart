import 'package:eslami_app/cores/utils/colors_manager.dart';
import 'package:eslami_app/model/intro_data_model.dart';
import 'package:eslami_app/ui/screens/home/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../cores/utils/assets_manager.dart';

class IntroScreen extends StatefulWidget {
  static const String routeName = "intro_screen";

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final controller = PageController();
  int currentPage = 0;
  bool isVisible=true;
  List<IntroDataModel> listIntro = [
    IntroDataModel(
      image: AssetsManager.introImage1,
      label: "Welcome To Islmi App",
      description: "",
    ),
    IntroDataModel(
      image: AssetsManager.introImage2,
      label: "Welcome To Islami",
      description: "We Are Very Excited To Have You In Our Community",
    ),
    IntroDataModel(
      image: AssetsManager.introImage3,
      label: "Reading the Quran",
      description: "Read, and your Lord is the Most Generous",
    ),
    IntroDataModel(
      image: AssetsManager.introImage4,
      label: "Bearish",
      description: "Praise the name of your Lord, the Most High",
    ),
    IntroDataModel(
      image: AssetsManager.introImage5,
      label: "Holy Quran Radio",
      description:
          "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];
  List<String> listImages = [
    AssetsManager.introImage1,
    AssetsManager.introImage2,
    AssetsManager.introImage3,
    AssetsManager.introImage4,
    AssetsManager.introImage5,
  ];
  void nextPage() {
    if (currentPage < listImages.length - 1) {
      currentPage++;
      controller.animateToPage(
        currentPage,
        duration: Duration(milliseconds: 400),
        curve: Curves.easeIn,
      );
    }
  }
  void prevPage() {
    if (currentPage > 0) {
      currentPage--;
      controller.animateToPage(
        currentPage,
        duration: Duration(milliseconds: 400),
        curve: Curves.easeIn,
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    if(currentPage==0){
      isVisible=false;
    }else{
      isVisible=true;
    }
    return Scaffold(
      backgroundColor: ColorManager.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Align(
                alignment: AlignmentGeometry.center,
                child: Image.asset(
                  AssetsManager.eslami_header,
                  width: screenWidth * 0.75,
                ),
              ),
              SizedBox(height: 25),
              Expanded(
                child: PageView.builder(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Image.asset(
                      listIntro[index].image,

                    );
                  },
                  controller: controller,
                  onPageChanged: (index) {
                    currentPage = index;
                  },
                  itemCount: listImages.length,
                ),
              ),
              SizedBox(height: 10),
              Text(
                  listIntro[currentPage].label,
                  style: TextStyle(
                    color: ColorManager.gold,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
              ),
              SizedBox(height: 40),
              Visibility(
                visible: isVisible,
                child: Text(
                  listIntro[currentPage].description,
                  style: TextStyle(
                    color: ColorManager.gold,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Visibility(
                    visible: isVisible,
                    maintainAnimation: true,
                    maintainSize: true,
                    maintainState: true,
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          prevPage();
                        });
                      },
                      child:Text(
                        "Back",
                        style: TextStyle(
                          color: ColorManager.gold,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  SmoothPageIndicator(
                      controller: controller,
                      effect: ExpandingDotsEffect(
                        dotHeight: 7,
                        dotWidth: 7,
                        activeDotColor: ColorManager.gold,
                        dotColor: Colors.white30
                      ),
                      count: 5),
                  (currentPage==listIntro.length-1)?
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
                    },
                    child: Text(
                      "Finish",
                      style: TextStyle(
                        color: ColorManager.gold,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ):
                  TextButton(
                    onPressed: () {
                      setState(() {
                        nextPage();
                      });
                    },
                    child: Text(
                      "Next",
                      style: TextStyle(
                        color: ColorManager.gold,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  )

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
