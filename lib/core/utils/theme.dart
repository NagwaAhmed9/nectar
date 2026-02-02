import 'package:flutter/material.dart';
import 'package:nectar/core/utils/app_color.dart';

class Apptheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    fontFamily: 'poppins',
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(
        color: App_Colors.grey,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: App_Colors.grey)
      ),
      focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: App_Colors.grey)
      ),
      errorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red)
      ),
      focusedErrorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red)
      ),
      disabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: App_Colors.grey)
      ),
    ),
    );
}