import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nectar/component/buttons/custom_button.dart';
import 'package:nectar/component/inputs/custom_text_form_field.dart';
import 'package:nectar/core/constant/app_images.dart';
import 'package:nectar/core/extension/navigation.dart';
import 'package:nectar/core/utils/app_color.dart';
import 'package:nectar/feature/auth/page/login_screen.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(padding: const EdgeInsets.fromLTRB(25, 35, 25, 25),
        child: SingleChildScrollView(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Container(
              alignment: Alignment.center,
              child: SvgPicture.asset(AppImages.carrotSvg,)),
          SizedBox(height: 80,),
                Text('Sign Up',
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: App_Colors.dark
                  ),
                ),
                SizedBox(height: 10,),
                Text('Enter your credentials to continue',
                  style: TextStyle(fontSize: 16,color: App_Colors.grey),
                ),
                SizedBox(height: 40,),
          CustomTextFormField(labelText:'Username'),
          SizedBox(height: 30,),
          CustomTextFormField(labelText:'Email',),
                SizedBox(height: 30,),
                CustomTextFormField(labelText:'Password',suffixIcon: Icon(Icons.remove_red_eye,color: App_Colors.primarycolor,),),
                SizedBox(height: 45,),
                custom_button(text: 'Sign Up', onPressed: () {
                },),
                SizedBox(height: 5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have an account?',
                      style: TextStyle(
                        color: App_Colors.dark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(onPressed: () {
                      pushWithReplacement(context, LoginScreen());
                    } ,
                        child: Text('Log in',
                          style: TextStyle( color: App_Colors.primarycolor),
                        )
                    )
                  ],
                )
         ],
        ),
        ),
      ),)
    );
  }
}