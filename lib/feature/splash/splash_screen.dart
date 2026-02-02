import 'package:flutter/material.dart';
import 'package:nectar/core/constant/app_images.dart';
import 'package:nectar/core/extension/navigation.dart';
import 'package:nectar/core/utils/app_color.dart';
import 'package:nectar/feature/welcome/welcomeScreen.dart';

class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
   
    Future.delayed(Duration(seconds: 3),() {
     pushWithReplacement(context,  WelcomeScreen());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     backgroundColor: App_Colors.primarycolor,
     body: Center(
       child: Image.asset(
         AppImages.logo,
         width: 300,
       ),
     ),

   );

  }
}