import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nectar/core/constant/app_images.dart';
import 'package:nectar/core/utils/app_color.dart';
import 'package:nectar/feature/Home/model/order_model.dart';
import 'package:nectar/feature/Home/widget/RecentCard.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  backgroundColor: Colors.white,
  centerTitle: true,
  title:SvgPicture.asset(AppImages.glogoSvg,
  width: 140,
  ),),
      body: Padding(
          padding: const EdgeInsets.fromLTRB(20,20 , 20, 0),
      child: SingleChildScrollView(
        child:Column(
          children: [
           Container(
             decoration: BoxDecoration(
               borderRadius: BorderRadius.all(Radius.circular(15)),
               color: App_Colors.grey2,

             ),
             child: TextFormField(
               decoration: InputDecoration(
                 hintText: 'Search Store',
                 prefixIcon: Icon(Icons.search),
                 fillColor: App_Colors.grey2,
                 filled: true,
                 border: OutlineInputBorder(),
                 enabledBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(20),
                   borderSide: BorderSide.none,
                 ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(20),
                   borderSide: BorderSide.none,
                 )
               ),
             )
           ) ,
            SizedBox(height: 15,),
            RecentOrderBuilder(title: 'Exclusive Offer',productList: products,),
            SizedBox(height: 20,),
            RecentOrderBuilder(title: 'Best Selling',productList: products2,),
          ],
        ),
      ),),

    );
  }
}



