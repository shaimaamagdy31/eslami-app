
import 'package:eslami_app/ui/screens/hadeth_details/hadeth_details_screen.dart';
import 'package:eslami_app/ui/screens/home/screen/home_screen.dart';
import 'package:eslami_app/ui/screens/intro/intro_screen.dart';
import 'package:eslami_app/ui/screens/sura_details/sura_details_screen.dart';
import 'package:flutter/material.dart';

void main(){


  runApp(MyApp());


}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: " Eslami ",
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName:(context)=>HomeScreen(),
        SuraDetailsScreen.routeName:(context)=>SuraDetailsScreen(),
        IntroScreen.routeName:(context)=>IntroScreen(),
        HadethDetailsScreen.routeName:(context)=>HadethDetailsScreen(),

      },
      initialRoute: HomeScreen.routeName,
    );
  }
}
