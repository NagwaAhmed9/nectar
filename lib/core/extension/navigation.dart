import 'package:flutter/material.dart';

pushTo(BuildContext context, Widget page){
  Navigator.push(context,
    MaterialPageRoute(builder: (context) => page),
  );
}

pushWithReplacement(BuildContext context, Widget page){
  Navigator.pushReplacement(context,
    MaterialPageRoute(builder: (context) => page),
  );
}