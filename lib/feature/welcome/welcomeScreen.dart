import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nectar/component/buttons/custom_button.dart';
import 'package:nectar/core/constant/app_images.dart';
import 'package:nectar/core/extension/navigation.dart';
import 'package:nectar/feature/auth/page/login_screen.dart';

class WelcomeScreen extends StatelessWidget{
  const WelcomeScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImages.welcome,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xff0E1727).withValues(alpha: 0),
                      Color(0xff858585).withValues(alpha: 0.4) ,
                    ]
                  )
                ),
              )
          ),
          Positioned(
            bottom: 80,
              right: 30,
              left: 30,
              child: Column(
                children: [
                  SvgPicture.asset(AppImages.wcarrotSvg),
                  SizedBox(height: 20,),
                  Text(
                    'Welcome \nto our store' ,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Get your groceries in as fast as one hour',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                     // color: App_Colors.grey,
                      color: Colors.grey
                    ),
                  ),
                  SizedBox(height: 40,),
                  custom_button(text: 'Get Started', onPressed: (){pushWithReplacement(context, LoginScreen());},)
                ],
              )
          ),
        ],
      ),
    );
  }
}