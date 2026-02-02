import 'package:flutter/material.dart';
import 'package:nectar/core/utils/app_color.dart';

class custom_button extends StatelessWidget {
  const custom_button({
    super.key, required this.text, required this.onPressed,
  });
  final String text;
  final Function() onPressed;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: double.infinity ,
        height: 60,
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: App_Colors.primarycolor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(19)
                )
            ),
            onPressed: onPressed ,
            child: Text(text ,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 20,
                color: Colors.white,
              ),
            )
        )
    );
  }
}

