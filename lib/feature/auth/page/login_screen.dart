import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nectar/component/buttons/custom_button.dart';
import 'package:nectar/core/constant/app_images.dart';
import 'package:nectar/core/extension/navigation.dart';
import 'package:nectar/core/utils/app_color.dart';
import 'package:nectar/feature/auth/page/signUp_screen.dart';
import 'package:nectar/feature/main/main_screen.dart';
import '../../../component/inputs/custom_text_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen ({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool obscureText= true;
  var formKey= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SafeArea(
          child:
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 35, 25, 25),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        alignment: Alignment.center,
                        child: SvgPicture.asset(AppImages.carrotSvg,)),
                    SizedBox(height: 80,),
                    Text('Login',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: App_Colors.dark
                    ),
                    ),
                    SizedBox(height: 10,),
                    Text('Enter your email and password',
                    style: TextStyle(fontSize: 16,color: App_Colors.grey),
                    ),
                    SizedBox(height: 40,),
                    CustomTextFormField(labelText:'Email',
                    validator: (value){
                      if(value?.isEmpty ?? true)
                        {
                          return 'Please Enter Your Email';
                        }
                      return null;
                    },
                    ),
                    SizedBox(height: 20,),
                    CustomTextFormField(labelText:'Password',
                   validator: (value){
                     if(value?.isEmpty ?? true)
                     {
                       return 'Please Enter Your Password';
                     } else if (value!.length<6){
                       return 'Password must be at least 6 character';
                     }
                     return null;
                   },
                   obscureText: obscureText  ,
                   onChanged: (value) {} ,
                      suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              obscureText=!obscureText;
                            });

                      },
                          icon: Icon(obscureText ? Icons.remove_red_eye : Icons.visibility_off
                            , color: App_Colors.primarycolor ,)),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(onPressed: () {} ,
                          child: Text('Forget Password?',
                            style: TextStyle( color: App_Colors.primarycolor),
                          )
                      ),
                    ),
                    SizedBox(height: 10,),
                    custom_button(text: 'Log in', onPressed: () {
                      if(formKey.currentState?.validate()?? false){
                        pushWithReplacement(context, MainScreen());
                      }
                    },),
                    SizedBox(height: 5,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Don\'t have an account?',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: App_Colors.dark,
                        ),
                        ),
                        TextButton(onPressed: () {
                         pushWithReplacement(context, SignUpScreen());
                        } ,
                            child: Text('Sign Up',
                            style: TextStyle( color: App_Colors.primarycolor),
                            )
                        )
                      ],
                    )


                  ],
                ),
              ),
            ),
          )
      )

    );
  }
}



